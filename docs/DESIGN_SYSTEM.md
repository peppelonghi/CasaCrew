# Guida visiva

La guida completa (regole, componenti, colori, tipografia, mockup) è in
[`packages/casacrew_design_system/docs/design-system.md`](../packages/casacrew_design_system/docs/design-system.md),
accanto al codice e ai mockup che cita.

In breve:

- Nelle schermate si usano solo i componenti `Crew*` del design system; se ne
  manca uno si aggiunge prima lì.
- Testo solo dai ruoli del `TextTheme`, colori solo da `ColorScheme` o
  `CrewColors`: niente valori scritti a mano (lo controlla il test di
  architettura in `casacrew_test_utils`).
- Una sola azione primaria per area, pulsanti a pillola, aree toccabili di
  almeno 44.
- Il colore da solo non comunica uno stato: serve sempre il testo.
- Non usare il logo RE/MAX.
