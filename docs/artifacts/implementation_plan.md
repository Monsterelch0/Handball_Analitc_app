# Sprint 1.5 — UX Improvements & Pro Analytics Features

## Problem

1. **Court clarity** — Users can't see which team's goal is on which side of the court, or which direction the attacking team is shooting towards.
2. **Missing pro-level data capture** — Only shot events are tracked. Real handball analytics requires turnovers, suspensions, assists, time-on-court, and more.

---

## Part A: UX Improvements (Immediate)

### A1. Court Team Labels & Direction

#### [MODIFY] [interactive_court.dart](file:///c:/Users/Braches/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/widgets/interactive_court.dart)

- Add `homeTeamName`, `awayTeamName`, and `attackingTeam` parameters
- Draw **team labels** at each goal end (e.g. "← HSG Heim" on left, "TV Gast →" on right)
- Colour the **goal lines** and **6m arcs** in team colours (cyan for home, amber for away)
- Draw an **attacking direction arrow** near the centre line showing which way the selected team is shooting
- On **half-time swap** (HZ 2), flip which team is on which side

### A2. Goal Grid Context

#### [MODIFY] [goal_target_grid.dart](file:///c:/Users/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/widgets/goal_target_grid.dart)

- Add a header showing **whose goal** you're shooting at (e.g. "Tor von TV Gast")
- Tint the grid border in the **defending team's colour** so it's clear it's the opponent's goal

### A3. Improved Scoreboard

#### [MODIFY] [match_engine_screen.dart](file:///c:/Users/Braches/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/screens/match_engine_screen.dart)

- Colour-code team names in the app bar (cyan for home, amber for away)
- Add **shooting direction indicator** ("← angreifend") below the team toggle
- Show the **currently selected player + keeper** prominently as a status row

---

### A4. Match Setup & Roster Management (New Requirement)

#### [NEW] [match_setup_screen.dart](file:///c:/Users/Braches/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/screens/match_setup_screen.dart)

- **Team Configuration**: Enter Home/Away team names.
- **Roster Management**:
    - **Add Player**: Manual entry (Name, Number, Position).
    - **Select Starters**: Pick active players from the roster before the match starts.
- **Navigation**: Replace direct demo launch in [home_screen.dart] with navigation to this screen.

### A5. Visibility Improvements

- **Review** `MatchEngineScreen` layout to ensure turnover/suspension buttons are prominent.
- Update `_buildExtraActions` to use larger, distinct buttons or meaningful icons.
- Ensure event feed clearly indicates these events.

---

## Part B: Pro Analytics Features (Roadmap)


### B1. Additional Event Types

> [!IMPORTANT]
> These are essential for Bundesliga/EHF-level analytics and differentiate from simple score tracking.

#### [NEW] [event_turnover.dart](file:///c:/Users/Braches/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/models/event_turnover.dart)

Track **turnovers** with subtypes:
| Type | German Label |
|---|---|
| `bad_pass` | Fehlpass |
| `steps` | Schrittfehler |
| `offensive_foul` | Stürmerfoul |
| `double_dribble` | Doppeldribbling |
| `passive_play` | Passivspiel |
| `lost_ball` | Ballverlust |

Fields: `playerId`, `type`, `courtX/Y`, `gameTimeSec`, `half`

#### [NEW] [event_suspension.dart](file:///c:/Users/Braches/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/models/event_suspension.dart)

Track **2-minute suspensions / red cards / blue cards**:
- `playerId`, `type` (yellow, 2min, red, blue), `gameTimeSec`, `half`
- Auto-track **player availability** (6 vs 5 / 5 vs 4 situations)

#### [NEW] [event_assist.dart](file:///c:/Users/Braches/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/models/event_assist.dart)

- Add optional `assistPlayerId` to shot events
- Track where the assist pass came from (wing cross, pivot pass, backcourt switch)

### B2. Time-on-Court Tracking

#### [NEW] [substitution_tracker.dart](file:///c:/Users/Braches/OneDrive%20-%20WITTE%20Automotive%20GmbH/Dokumente/Uni/Handball/Handball_Analitc_app/lib/providers/substitution_tracker.dart)

- Track substitution events (player in / player out)
- Compute **minutes played** per player
- Detect over/under-utilisation

### B3. Power Play / Man-Down Stats

- Track events during numerical advantage/disadvantage situations
- Compute **PP goal %** and **PK save %** (like hockey special teams)

### B4. Advanced Analytics (Sprint 3+)

| Feature | Description |
|---|---|
| **xG Model** | Expected Goals based on shot position, shot type, game situation |
| **Heatmaps** | Per-player shot origin density maps |
| **Goalkeeper Zones** | Save % per zone (the inverse-goalkeeper model) |
| **Momentum Graph** | Real-time scoring momentum (rolling goal difference) |
| **Sankey Diagrams** | Attack flow: possession start → play type → shot zone → result |

---

## Verification Plan

### Automated Tests
- Run `flutter run -d windows` and visually verify court labels and colours
- Test half-time swap flips the team sides
- Verify goalkeeper selector shows correct defending roster

### Manual Verification
- Have user track a full simulated match with both teams scoring
- Confirm court dots are colour-coded per team
- Confirm event feed shows team affiliation clearly
