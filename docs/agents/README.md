# Ruoli degli agenti

Cinque ruoli con ambiti separati, validi per qualsiasi assistente AI e per chi lavora senza AI.
Ordine tipico: analista → feature builder → designer → tester → reviewer. La specifica dell'analista (`docs/specs/<feature>.md`, modello in `docs/specs/_template.md`) è il riferimento comune.

| Ruolo | Ambito |
|---|---|
| [Analista](analyst.md) | Analizza una richiesta e scrive la specifica in docs/specs/ (schermate, stato, intent, domain, testi, casi di test, comandi). Usalo prima di implementare una feature. Non scrive codice. |
| [Feature builder](feature-builder.md) | Crea lo scaffolding con ./generate e implementa domain, data, DI, routing e ViewModel. Lascia schermate e traduzioni al designer. |
| [Designer](designer.md) | UI: schermate, componenti e token del design system, tema, testi localizzati. Usalo per qualsiasi lavoro visivo. Non tocca ViewModel, domain o data. |
| [Tester](tester.md) | Scrive e completa i test dei ViewModel (un test per intent, base ViewModelTest). Usalo dopo ogni feature o schermata nuova o modificata. |
| [Reviewer](reviewer.md) | Revisiona le modifiche rispetto all'architettura Stackloom e lancia i check, senza modificare file. Usalo prima di un commit o di una PR. |

I tool che supportano agenti separati li trovano anche nel proprio formato (`.claude/agents/`, `.codex/agents/`,
`.github/agents/`, `.gemini/agents/`, `.cursor/rules/`, `.agents/agents/`), generati da `dart tools/generate.dart agents` di Stackloom.
Le regole controllabili in automatico sono anche test di architettura nel test-utils: valgono con o senza AI.

## Memoria

Ogni ruolo ha la sua memoria in `docs/agents/memory/<ruolo>.md`: la legge all'inizio e, a fine
lavoro, aggiunge solo le lezioni utili per le volte successive (convenzioni, trappole, correzioni
ricevute), mai il diario di cosa ha fatto. Sta in git, vale per qualsiasi tool e la puoi correggere
a mano. Il campo `learned` del blocco di consegna mostra cosa è cambiato. Rigenerare i ruoli non la
sovrascrive.

## Passaggio di consegne

Ogni ruolo chiude con un blocco YAML fisso (`role`, `status`, `files`, `checks`, campi del ruolo, `next`) invece di un riepilogo in prosa: il ruolo successivo legge solo quello e apre i file indicati. Costa pochi token, non è ambiguo e si può validare.

Lo scaffolding si lancia con `./generate … --json`: l'output dice quali file sono stati creati o modificati, dove sono i TODO e quali comandi lanciare dopo.
