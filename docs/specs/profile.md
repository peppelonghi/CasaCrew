# Specifica feature: `profile`

## Obiettivo
Schermata dedicata al profilo dell'utente e alle firme predefinite per Studio Grafiche (`DraftKind.property`) e Contenuti social (`DraftKind.topic`), raggiungibile dal tile profilo in `HomeShellScreen` (footer della `CrewSidebar` e header di `CrewMoreMenu`).

## Navigazione
- `HomeCoordinator.getProfileDestination()` -> `ProfileRoutingModule.profileNode` (`/profile`), implementato in `AppHomeCoordinator`.
- `HomeShellProfileTile` (sidebar e menu "Altro") invia `ProfilePressed` -> `HomeShellViewModel` emette `NavigationEffect.push(_coordinator.getProfileDestination())`.
- `ProfileScreen` mostra `CrewAppBar` con back button (`ProfileBackRequested` -> `NavigationEffect.pop()`). La schermata non mostra la `CrewSidebar` né la `CrewBottomNav`.

## Stato (`ProfileData` — UiModel, zero tipi `casacrew_domain` nello screen)
- Dati personali (`ProfileRepository`):
  - `userId`, `fullName`, `roleTitle`, `phone`, `contactLine`, `defaultOrganizationId`
  - `organizationEyebrow(l10n)` (`<ORG> · SPAZIO PRIVATO` o `SPAZIO PRIVATO`)
  - `initials`
- Firme predefinite (`SignatureRepository`):
  - `selectedSignatureTab`: `ProfileSignatureTab.studio` | `ProfileSignatureTab.social`
  - Studio (`DraftKind.property`): `studioName`, `studioRole`, `studioContact`, `studioPortraitUrl`, `studioLogoUrl`, `studioLogoOnDark`
  - Social (`DraftKind.topic`): `socialText`, `socialPortraitUrl`, `socialLogoUrl`, `socialLogoOnDark`
- Stato salvataggio: `isSaving`, `hasPendingChanges`, `canSave`.

## Intent ed Effect (`ProfileIntent` / `ProfileEffect`)
- `InitProfile`: osserva `ProfileRepository.watch()`, `SignatureRepository.watch(DraftKind.property)`, `SignatureRepository.watch(DraftKind.topic)`.
- `ProfileFieldChanged({fullName, roleTitle, phone, contactLine})`: aggiorna i dati personali in memoria.
- `ProfileSignatureTabChanged(ProfileSignatureTab)`: cambia tab tra Studio Grafiche e Contenuti social.
- `ProfileStudioSignatureChanged({name, role, contact, portraitUrl, clearPortrait, logoUrl, clearLogo, logoOnDark})`: aggiorna la firma Studio in memoria.
- `ProfileSocialSignatureChanged({text, portraitUrl, clearPortrait, logoUrl, clearLogo, logoOnDark})`: aggiorna la firma Social in memoria.
- `ProfileSaveRequested`: salva in parallelo `ProfileRepository.save(...)`, `SignatureRepository.save(DraftKind.property, ...)` e `SignatureRepository.save(DraftKind.topic, ...)`.
- `ProfileBackRequested`: torna indietro (`NavigationEffect.pop()`).
- Effect: `MessageEvent` (`ShowSnackBar` su successo/errore salvataggio).

## Casi di test (`ProfileViewModelTest`)
1. `InitProfile` osserva `ProfileRepository` e `SignatureRepository` per entrambe le sezioni e popola `ProfileData`.
2. `ProfileFieldChanged` aggiorna i campi personali in `ProfileData` senza chiamare `save`.
3. `ProfileSignatureTabChanged` cambia il tab attivo tra Studio Grafiche e Contenuti social.
4. `ProfileStudioSignatureChanged` e `ProfileSocialSignatureChanged` aggiornano rispettivamente la firma Studio e Social.
5. `ProfileSaveRequested` salva profilo e entrambe le firme in parallelo, mostrando feedback di successo o errore.
6. `ProfileBackRequested` emette `NavigationEffect.pop()`.
