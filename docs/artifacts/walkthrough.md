# Sprint 1.5 & Visibility Update Walkthrough

I have addressed the feedback regarding feature visibility and the lack of a proper match setup flow.

## 1. Match Setup Screen (New Feature)
Instead of launching directly into a demo match, you now land on a **Match Setup** screen.

### Features:
- **Set Team Names**: Manually enter names for Home and Away teams.
- **Manage Rosters**:
    - **Add Players**: Use the `+ Spieler` button to add players manually (Name, Number, Position).
    - **Select Starters**: Check the box next to a player to include them in the **Starting 7**.
    - **Counter**: Shows total players and selected starters count.
- **Navigation**: Click "SPIEL STARTEN" to launch the match with your configured teams.

This replaces the hardcoded demo data with a flexible entry point suitable for amateur leagues.

## 2. Match Engine Visibility Improvements
The "Extra Actions" (Turnovers, Suspensions) were reportedly hard to find or not visible.

### Changes:
- **Layout Update**: Changed the action bar from a `Row` to a `Wrap` layout. This ensures that on smaller screens (phones), the buttons flow to the next line instead of being cut off or hidden.
- **Button Style**: The buttons remain color-coded (Red for Turnovers, Amber for Suspensions) for quick recognition.

## 3. Backend & Setup (Recap)
- **Supabase**: Configuration is ready in `lib/config/env.dart`.
- **Database**: Drift schema is defined. **Action Required**: Run `dart run build_runner build` to generate the database code.

## Next Steps
- Verify the new flow by clicking "Spiel starten" on the Home Screen.
- Add players to both teams and select your starters.
- Start the match and verify that the "Ballverlust" and "Strafe" buttons are visible and accessible.
