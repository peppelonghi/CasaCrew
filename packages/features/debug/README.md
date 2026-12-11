# Debug

Feature `casacrew_debug`: schermate per sviluppo e prove, non per gli utenti.

| Schermata | Route | Cosa fa |
| --- | --- | --- |
| Componenti | `/debug` | Vetrina dei componenti del design system |
| Prova Gemini Nano | `/assistant/nano` | Apre la prova del modulo assistant (via `DebugCoordinator`) |

La prova di Gemini Nano sta nel modulo `assistant`
(`lib/src/presentation/nano_probe/`, vedi il suo README e `native/README.md`).
