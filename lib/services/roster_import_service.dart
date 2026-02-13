import '../services/handball_net_scraper.dart';

class RosterImportService {
  final _scraper = HandballNetScraper();

  /// Parses an imported roster from a URL or Text.
  Future<List<ScrapedPlayer>> parseImport(String input) async {
    final trimmed = input.trim();
    if (trimmed.startsWith('http')) {
      // Try scraper first
      final players = await _scraper.fetchTeamRoster(trimmed);
      if (players.isNotEmpty) return players;
      
      return [];
    } else {
      return parseText(trimmed);
    }
  }

  /// Parses raw text pasted by user (e.g. from Excel/Web).
  /// Handles "Rank. Name Metric" and ignores headers/footers.
  List<ScrapedPlayer> parseText(String text) {
    final players = <ScrapedPlayer>[];
    final lines = text.split(RegExp(r'\r\n|\r|\n'));
    
    // Regex for:
    // 1. "2. Leonhard Mika 1" (Number + Dot + Space + Name + Space + Metric)
    // 2. "7 Max Mustermann" (Number + Space + Name)
    // 3. "2.	Leonhard Mika	1" (Tabs)
    // Captures: Group 1 (Number), Group 2 (Name)
    final lineRegex = RegExp(r'^(\d+)[\.\t\s]+\s*([A-Za-zÄÖÜäöüß\-\s]+?)[\d\t]*$');

    for (var line in lines) {
      line = line.trim();
      if (line.isEmpty) continue;
      
      // Filter out header lines or unlikely player lines
      if (line.toLowerCase().startsWith('spieler') || 
          line.toLowerCase().contains('tor') ||
          line.toLowerCase().contains('siebenmeter') ||
          line.toLowerCase().contains('zwei minuten')) continue;

      // Check if line is just a team name (no number at start)
      // For now, we just ignore it and parse all players found. 
      // User is editing ONE team, so we assume they pasted relevant data.
      
      final match = lineRegex.firstMatch(line);
      if (match != null) {
        final numberStr = match.group(1);
        var name = match.group(2)?.trim();
        
        if (numberStr != null && name != null && name.isNotEmpty) {
          // Clean up name if it captured trailing digits/tabs that regex didn't exclude
          // (The regex above is non-greedy for name, but let's be safe)
          name = name.replaceAll(RegExp(r'[\d\t]+$'), '').trim();
          
          // Heuristic: Name should have at least 3 chars?
          if (name.length < 3) continue;

          players.add(ScrapedPlayer(
            number: int.tryParse(numberStr),
            name: name,
          ));
        }
      }
    }
    return players;
  }
}
