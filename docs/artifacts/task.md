# Antigravitey — Handball Analytics Ecosystem

## Phase 0: Architecture & Planning
- [x] Research nuLiga API, handball.net ICS, offline-first patterns
- [x] Write implementation plan (roadmap, schema, widget strategy)
- [x] Get user approval on plan

## Sprint 1: MVP — Match Engine & Core Data
- [x] Scaffold Flutter project (web, windows, android, ios)
    - [x] Create project with `flutter create`
    - [x] Add dependencies (riverpod, google_fonts, uuid)
    - [x] Set up project structure (folder layout)
    - [x] Configure launch icons & native metadata
- [x] Configure Supabase project & env (Manual setup required, see README)
- [x] Implement PostgreSQL schema (players, matches, events, teams)
- [x] Set up Drift (SQLite) local database mirroring schema
    - [x] Define Tables (Matches, Players, Events) in Dart
    - [x] Configure `drift` and `sqlite3` dependencies
    - [x] Run `build_runner` to generate `database.g.dart`
    - [x] Verify database connection on device
- [x] Build Interactive Court Map widget (40m×20m, tap-to-record)
- [x] Build 3×3 Goal Target Grid widget
- [x] Implement EventShot model (shooter ↔ goalkeeper link)
- [x] Build live-match data entry screen
- [x] Basic sync service (local ↔ Supabase)

## Sprint 1.5: UX Improvements & Pro Features
- [x] Court team labels + direction arrows
- [x] Goal grid "Tor von [Gegner]" header
- [x] Colour-coded scoreboard
- [x] **UI Visibility Review**: Ensure Turnovers/Suspensions are clearly visible/accessible (Implemented Wrap layout)
- [x] **Starting Lineup Selection**: UI to select active roster before match start (MatchSetupScreen) - *Fixed navigation bug*
- [x] Event types:
    - [x] Turnovers (Live recording UI)
    - [x] Suspensions (Live recording UI + Timer)
    - [x] Assists (Input UI)
- [x] Substitution / time-on-court tracking (UI for live subs)
- [x] Power play / man-down stats
- [x] **Match Setup UX**: Position dropdown, duplicate jersey number validation, number-only entry
- [x] **Match Engine Flow**: Auto-switch attacking team after Goal/Turnover
- [x] **Shot Entry Popup**: Centered dialog with Goal Grid + Shot Type + Result on court tap
- [x] **Suspension Team Picker**: Players divided by team in suspension dialog

## Sprint 2: Data Integration
- [x] **Data Persistence**: Implement Drift DAOs (Teams, Players, Matches, Events) & Database Provider
- [x] **Team Management UI**: List, create, edit, delete teams & manage rosters
- [x] **Match History UI**: View past matches and scores (Calendar/History)
- [x] **Home Screen Integration**: Live stats & recent matches from database
- [x] **Match Persistence**: Save game data to local DB on match end
- [ ] nuLiga REST service (roster + schedule import) - *Deferred due to API access*
- [ ] handball.net ICS parser (match calendar) - *Deferred*

## Sprint 3: ICS Import & Team Features
- [ ] **ICS Schedule Import**: Fetch & parse match calendar from nuLiga/handball.net URL
- [ ] **Home Team Setting**: Select "My Team" to highlight matches and auto-set sides
- [ ] **Imported Match Management**: View imported schedule, convert to live match
- [ ] **Roster Management**: improved flow for adding players to imported teams

## Sprint 4: Advanced Analytics
- [ ] Weighted Efficiency / Threat Score algorithm
- [ ] Shot-origin heatmap visualization
- [ ] Responsive design (mobile/tablet/desktop)
- [ ] Dark mode & theming
- [ ] Auth & Row-Level Security
- [ ] Performance optimization
- [ ] Deployment (web hosting, app stores)
