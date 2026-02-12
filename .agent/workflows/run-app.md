---
description: How to run the Antigravitey Flutter app locally
---

## Prerequisites

- Flutter SDK installed (expected at `C:\dev\flutter`)
- Git

## Steps

// turbo-all

1. Add Flutter to PATH for current session:
```powershell
$env:Path = "C:\dev\flutter\bin;" + $env:Path
```

2. Navigate to the project and get dependencies:
```powershell
cd "c:\Users\Braches\OneDrive - WITTE Automotive GmbH\Dokumente\Uni\Handball\Handball_Analitc_app"
flutter pub get
```

3. Run on Chrome (web):
```powershell
flutter run -d chrome
```

4. Or run on Windows desktop:
```powershell
flutter run -d windows
```

## Troubleshooting

- If `flutter` is not recognised, ensure `C:\dev\flutter\bin` is in your PATH.
- If `flutter pub get` fails with permission errors, temporarily disable antivirus real-time scanning on `C:\dev\flutter`.
- If OneDrive causes lock issues, consider moving the project to a non-synced directory.
