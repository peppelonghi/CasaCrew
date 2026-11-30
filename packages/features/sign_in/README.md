# Sign in — login e inviti

Feature `casacrew_signin`: schermata di accesso con Google e ingresso
nell'agenzia tramite invito (Supabase).

Si entra solo su invito e solo con Google. Chi non è stato invitato non può
creare l'account.

## Tabelle

| Tabella | Cosa contiene |
| --- | --- |
| `auth.users` | Gli account (gestita da Supabase): dice **chi sei**. |
| `invitations` | Chi **può** entrare: email, agenzia (`organization_id`), ruolo, scadenza (`expires_at`, 7 giorni). |
| `memberships` | Chi **fa parte** di un'agenzia e con che ruolo. |
| `organizations` | Le agenzie. |
| `profiles` | Dati utente dell'app (nome, telefono, firma, ritratto, `default_organization_id`). |

Ruoli (enum `member_role`): `owner`, `manager`, `agent`. Gli inviti si fanno
con `manager` o `agent`.

## Flusso

```mermaid
flowchart TD
    A["Invito in invitations<br/>(email, agenzia, ruolo)"] --> B["Accedi con Google"]
    B --> C{"Esiste già in auth.users?"}
    C -->|No| D{"Hook check_invite:<br/>invito valido?"}
    D -->|No| E["403 Accesso solo su invito"]
    D -->|Sì| F["Crea l'utente + profiles"]
    C -->|Sì| G["rpc claim_invitations()"]
    F --> G
    G --> H{"Ha una membership?"}
    H -->|Sì| I["Entra nell'app"]
    H -->|No| J["Non fai parte di nessuna agenzia"]
```

1. **Hook `check_invite`** (Auth → Hooks → *Before User Created*): scatta solo
   al primo accesso. Se per quell'email non c'è un invito non accettato e non
   scaduto, blocca la creazione dell'account con 403.
2. **RPC `claim_invitations()`**: l'app la chiama dopo ogni login. In
   un'unica operazione elimina l'invito valido, crea la riga in `memberships`
   e imposta `default_organization_id` nel profilo. Se qualcosa fallisce
   viene annullato tutto e l'invito resta.
3. **Pulizia**: un job `pg_cron` (`delete-expired-invitations`, ogni giorno
   alle 03:17 UTC) cancella gli inviti scaduti. Fino ad allora un invito
   scaduto resta in tabella ma non vale, perché hook e RPC controllano
   `expires_at`.

"Allow new users to sign up" deve restare **attivo**: a filtrare chi entra è
l'hook, non quell'opzione.

## Invitare qualcuno

Dalla SQL Editor del progetto giusto (staging o prod), email in minuscolo:

```sql
insert into public.invitations (organization_id, email, role, token_hash)
select id, lower(trim('collega@gmail.com')), 'agent',
       encode(extensions.gen_random_bytes(32), 'hex')
from public.organizations
where name = 'Nome Agenzia';
```

`token_hash` è obbligatorio ma questo flusso non lo usa: basta un valore
casuale. L'utente compare in Authentication → Users solo dopo il primo login
riuscito.

## Prima agenzia e primo owner

```sql
select public.create_organization(
  'Nome Agenzia',
  (select id from auth.users where email = 'tua@email.com')
);
```

Se non sei ancora in `auth.users`, disattiva l'hook, fai il login con Google e
riattivalo subito.
