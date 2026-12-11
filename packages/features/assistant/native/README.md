# casacrew_on_device_ai

AI sul dispositivo per Casacrew. Oggi: **Gemini Nano su Android** (ML Kit
GenAI, Prompt API). Domani: Foundation Models su iOS. Sulle altre piattaforme
`createOnDeviceModel()` restituisce un modello che risponde «non supportato».

```mermaid
flowchart LR
  D["Dart: OnDeviceModel"] --> A["AndroidOnDeviceModel"]
  A -->|"binding JNIgen (dart:ffi + JNI)"| K["NanoBridge.kt"]
  K --> M["ML Kit GenAI → AICore → Gemini Nano"]
  K -.->|"DownloadListener implementato in Dart"| A
```

| File | Cosa |
| --- | --- |
| `android/src/main/kotlin/.../NanoBridge.kt` | `status()`, `download(listener)`, `generate(prompt, temperature)`, info sul telefono. Funzioni `suspend` → `Future` in Dart |
| `tool/jnigen.dart` | Genera i binding Dart di `NanoBridge` e `DownloadListener` |
| `lib/src/nano_bindings.g.dart` | Binding generati: **non modificare a mano** |
| `lib/src/on_device_model.dart` | L'interfaccia usata dall'app |
| `lib/src/android_on_device_model.dart` | Implementazione Android sui binding |
| `lib/src/unsupported_on_device_model.dart` | Web, iOS (per ora), desktop |
| `lib/src/create_on_device_model*.dart` | Import condizionale: sul web niente `dart:ffi`, quindi niente `jni` |

## Rigenerare i binding

Ogni volta che cambia `NanoBridge.kt`:

```bash
cd packages/features/assistant/native/example && flutter build apk --release
cd .. && dart run tool/jnigen.dart
```

L'app `example/` serve solo a JNIgen per trovare le classi compilate e le
dipendenze Gradle.

## Requisiti

- `minSdk` 26 (anche nell'app che usa il plugin).
- Nano solo su telefoni compatibili, con Android AICore aggiornato e
  bootloader bloccato. Sull'emulatore non c'è.
- Il plugin applica ancora `kotlin-android` (avviso KGP di Flutter): si
  toglie quando l'app passa a `android.builtInKotlin=true` (Flutter 3.47+).

## Log

`Casacrew --> [Nano] …` in console, tag `Nano` in logcat.
