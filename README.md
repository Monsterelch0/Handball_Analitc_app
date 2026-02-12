# Antigravitey — Handball Analytics Ecosystem

A cross-platform "Moneyball for Handball" scouting tool that tracks spatial shot origins, goal-target coordinates, and provides an inverse-goalkeeper relational model.

## Getting Started

### Prerequisites

1. **Flutter SDK** — [Install Flutter](https://docs.flutter.dev/get-started/install/windows/desktop)
2. **Supabase account** — [supabase.com](https://supabase.com)

### Setup

```bash
# 1. Clone the repo
git clone <your-repo-url>
cd Handball_Analitc_app

# 2. Add Flutter to PATH (if installed via git clone)
$env:Path = "C:\dev\flutter\bin;" + $env:Path

# 3. Install dependencies
flutter pub get

# 4. Run on Chrome
flutter run -d chrome

# 5. Run on Windows desktop
flutter run -d windows
```

### Supabase Setup

1. Create a new Supabase project.
2. Open the SQL Editor.
3. Paste and run `supabase/migrations/001_initial_schema.sql`.
4. Copy your Supabase URL and anon key.
5. Create `lib/config/supabase_config.dart`:

```dart
const supabaseUrl = 'https://YOUR-PROJECT.supabase.co';
const supabaseAnonKey = 'YOUR-ANON-KEY';
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   ├── constants.dart           # Handball positions, shot types
│   ├── team.dart                # Team model
│   ├── player.dart              # Player model
│   ├── match.dart               # Match model
│   └── event_shot.dart          # Shot event (core analytics)
├── providers/
│   └── match_engine_state.dart  # Live match state management
├── widgets/
│   ├── interactive_court.dart   # 40m×20m court CustomPainter
│   ├── goal_target_grid.dart    # 3×3 goal zone selector
│   └── quick_action_bar.dart    # Shot type/result entry
├── screens/
│   ├── home_screen.dart         # Dashboard
│   └── match_engine_screen.dart # Live tracking UI
└── services/                    # (Sprint 2+)
```

## Architecture

- **Frontend**: Flutter (single codebase — Web, Windows, Android, iOS)
- **Backend**: Supabase (PostgreSQL)
- **Local DB**: SQLite via Drift (offline-first)
- **State**: Riverpod
- **Data flow**: `UI → ChangeNotifier → Drift/SQLite → Sync queue → Supabase`

## License

MIT
