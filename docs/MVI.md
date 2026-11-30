# Schermate MVI

La **View** traduce i gesti dell’utente in intenti e disegna lo stato che riceve.
Il **ViewModel** registra gli handler in `registerIntents()` tramite `onIntent`.
La UI invia gli intenti con `dispatch(intent)`, senza chiamare direttamente i
metodi che caricano o modificano i dati.

| Tipo | Direzione | Esempio |
| --- | --- | --- |
| `UiIntent` | View → ViewModel | `RefreshRequested` o `ItemSelected(id)`. Descrive cosa è successo, senza decidere come gestirlo. |
| `UiState<Data>` | ViewModel → View | Lista corrente, `isLoading`, errore. È una fotografia immutabile di ciò che va mostrato. |
| `UiEffect` | ViewModel → View, una volta | Aprire una schermata, mostrare uno snackbar o chiedere di riprovare. |
| `ScreenResumed` / `ScreenPaused` | BaseScreen → ViewModel | Notifiche di ciclo di vita tramite `onCommonEvent`, distinte dagli intenti della feature. |

Un filtro selezionato appartiene allo **stato**: deve essere ancora visibile
alla prossima ricomposizione. Aprire il dettaglio è un **effetto**: la
ricomposizione non deve aprirlo di nuovo. Il canale degli effetti
(`uiEvents`) è separato dallo stato e accoda quelli emessi prima che la
schermata si metta in ascolto.

```mermaid
flowchart LR
    View["View / BaseScreen"]
    VM["BaseViewModel"]
    Domain["Contratto repository in domain"]
    Data["Implementazione in data"]
    Router["NavigationExecutor nello shell"]
    View -->|"dispatch(UiIntent)"| VM
    VM -->|"UiState: data, loading, error"| View
    VM -->|"UiEffect: messaggio, errore, navigazione"| View
    VM --> Domain
    Data -.->|implementa| Domain
    View -->|"inoltra NavigationEffect"| Router
```

## Esempio: ricaricare una lista

`networkAction` gestisce il caricamento e l’esito della chiamata. Se
l’operazione fallisce, `handleFailure` aggiorna lo stato ed emette un
`FailureEffect`. `BaseScreen` decide come mostrarlo e, se il ViewModel ha
fornito un callback, consente di riprovare. Se la sorgente produce aggiornamenti
continui, si usa `streamAction` con uno stream o un flow di risultati.

```mermaid
sequenceDiagram
    actor U as Utente
    participant V as View / BaseScreen
    participant VM as ViewModel
    participant R as Repository
    U->>V: Tocca Aggiorna
    V->>VM: dispatch(RefreshRequested)
    VM-->>V: Stato con isLoading = true
    VM->>R: Carica la lista
    alt Successo
        R-->>VM: Dati
        VM-->>V: Nuovo stato con lista e loading spento
    else Errore
        R-->>VM: Errore
        VM-->>V: Stato di errore e FailureEffect
        V-->>U: Messaggio ed eventuale Riprova
    end
```
