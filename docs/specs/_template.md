# <Feature> — specifica

> Scritta dall'analista (vedi `docs/agents/analyst.md`). È il punto di partenza di feature builder, designer, tester e reviewer.

## Obiettivo

<Due righe: cosa ottiene l'utente.>

**Fuori ambito:** <cosa non si fa adesso.>

## Feature e schermate

- Feature: `<nome_feature>` (nuova | esistente)
- Schermate: `<nome_schermata>`, …

### `<nome_schermata>`

| | |
|---|---|
| Stato | `campo: Tipo` — significato |
| Intent | `Init…` (iniziale), `…` |
| UiEffect | `…` |
| Navigazione | verso `<destinazione>` quando … |

## Domain e dati

| Elemento | Tipo | Nuovo / esistente | Note |
|---|---|---|---|
| `<Model>` | modello | | |
| `<X>Repository` | repository | | metodi: … |
| `<datasource>` | network / local | | |

## Testi (it / en)

| Chiave | Italiano | Inglese |
|---|---|---|
| | | |

## Casi di test

| Schermata | Intent | Dato | Quando | Allora |
|---|---|---|---|---|
| | | | | |

## Scaffolding (in ordine)

```sh
./generate feature <nome_feature>
```

## Rischi e domande aperte

- …
