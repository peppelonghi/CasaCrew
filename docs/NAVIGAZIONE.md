# Navigazione

Una feature **dichiara** le schermate che offre; l’app **decide** come
collegarle; il router **esegue** lo spostamento.

| Pezzo | Cosa fa |
| --- | --- |
| `NavigationGraph` / `GraphNode` | La feature dichiara le sue route: percorso, contenuto, eventuale destinazione iniziale e sottorotte. |
| Coordinator | La feature espone una domanda come `getStartDestination()`. Lo shell implementa la risposta in `AppSplashCoordinator`, così Splash non importa la feature di destinazione. |
| `NavigationEffect` | Il ViewModel chiede un’azione come push, replace o pop. `BaseScreen` ascolta l’effetto e lo passa al `NavigationExecutor`. |
| Adapter | Nello shell (`lib/routing/go_router/`) converte i grafi in route di **go_router** e l’executor traduce gli effetti nelle operazioni sul back stack. |

**Perché c’è l’adapter?** Il grafo descrive una destinazione senza tipi del
router. Il ViewModel non usa un controller né un contesto di navigazione.
Così puoi testare che il ViewModel emetta la richiesta giusta senza avviare
il router, e cambiare la libreria di navigazione intervenendo nello shell.
Restano responsabilità dell’adapter la traduzione delle route, il back stack
e il modo in cui il router trasporta gli argomenti.

## Esempio: dalla Splash alla schermata iniziale

Il `SplashViewModel` chiede al coordinator la destinazione (login o home, in
base alla sessione) e chiama `emitNavigation(NavigationEffect.go(destination))`.
L’effetto viene consumato una volta: ridisegnare la Splash non ripete la
navigazione.

```mermaid
sequenceDiagram
    participant VM as SplashViewModel
    participant C as AppSplashCoordinator
    participant B as BaseScreen
    participant E as NavigationExecutor
    participant R as go_router
    VM->>C: getStartDestination()
    C-->>VM: GraphNode della destinazione
    VM-->>B: NavigationEffect
    B->>E: execute(effect)
    E->>R: Aggiorna il back stack
```

Se due feature usano tipi diversi per gli argomenti della stessa transizione,
registra nello shell una conversione in `NavigationArgsRegistry`. Non serve
che la feature di partenza importi la feature di arrivo.
