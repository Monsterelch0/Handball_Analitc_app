import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class HandballNetScraper {
  
  /// Extracts the team ID from a handball.net ICS URL.
  /// Example: webcal://handball.net/.../nuliga.hnr.1643851.ics -> nuliga.hnr.1643851
  String? extractTeamIdFromUrl(String url) {
    final regex = RegExp(r'(nuliga\.hnr\.\d+)');
    final match = regex.firstMatch(url);
    return match?.group(1);
  }

  /// Fetches the schedule for a given team ID and returns a map of match Identifier to Score.
  /// We'll use Date + Opponent as a key, or just return a list of defined matches to merge.
  /// Returns List of (Date, HomeTeam, AwayTeam, HomeScore, AwayScore)
  Future<List<ScrapedMatchResult>> fetchTeamSchedule(String teamId) async {
    final url = 'https://www.handball.net/mannschaften/$teamId/spielplan';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) {
        print('Failed to fetch schedule: ${response.statusCode}');
        return [];
      }

      final html = response.body;
      // Find __NEXT_DATA__
      final jsonRegex = RegExp(r'<script id="__NEXT_DATA__" type="application/json">(.+?)</script>');
      final match = jsonRegex.firstMatch(html);
      
      if (match != null) {
        final jsonStr = match.group(1)!;
        final json = jsonDecode(jsonStr);
        
        // Traverse JSON structure. This is fragile and depends on handball.net's structure.
        // Usually: props -> pageProps -> team -> matches (or similar)
        // Let's try to find the "matches" list recursively or knowing the path.
        // Path often: props.pageProps.initialState.team.matches OR props.pageProps.data...
        
        // We will try to find a list that looks like matches.
        // For efficiency, let's look for "matches" or "games" in the json structure if we can't be sure of the path.
        // But for now, let's try a standard path for Next.js props.
        
        // Detailed inspection of such JSON usually shows:
        // props -> pageProps -> data -> team -> matches
        
        final props = json['props'] as Map<String, dynamic>?;
        final pageProps = props?['pageProps'] as Map<String, dynamic>?;
        
        // The structure varies. Let's try to be robust. 
        // We look for a list containing "homeTeam" and "guestTeam".
        
        // Strategy: Flatten the JSON or search? 
        // Let's assume standard path first.
        // If we can't find it, we might return empty.
        
        // Based on typical structure:
        // pageProps -> team -> matches
        
        var matchesData = _findMatchesList(pageProps);
        if (matchesData != null) {
           return _parseMatches(matchesData);
        }
      }
    } catch (e) {
      print('Error scraping schedule: $e');
    }
    return [];
  }

  List<dynamic>? _findMatchesList(Map<String, dynamic>? root) {
     if (root == null) return null;
     
     // Check known paths
     if (root.containsKey('team') && root['team'] is Map) {
       final team = root['team'];
       if (team['matches'] is List) return team['matches'];
       if (team['games'] is List) return team['games'];
     }
     
     // Recursively search (limited depth to avoid insanity)?
     // For now, let's stick to 'team' -> 'matches'.
     // Maybe 'schedule'? 
     if (root['schedule'] is List) return root['schedule'];

     return null;
  }

  List<ScrapedMatchResult> _parseMatches(List<dynamic> rawMatches) {
    final results = <ScrapedMatchResult>[];
    for (final m in rawMatches) {
      try {
        // Extract basic data
        final home = m['homeTeam']?['name'] ?? m['homeTeamName'];
        final away = m['guestTeam']?['name'] ?? m['guestTeamName'];
        final dateStr = m['gDate'] ?? m['date']; // "2023-10-14"
        final timeStr = m['gTime'] ?? m['time']; // "18:00"
        
        final result = m['resultSummary']; // "25:22" or similar
        // Or sometimes 'goalsHome' / 'goalsGuest'
        
        int? homeScore;
        int? awayScore;

        if (m['goalsHome'] != null) homeScore = int.tryParse(m['goalsHome'].toString());
        if (m['goalsGuest'] != null) awayScore = int.tryParse(m['goalsGuest'].toString());

        if (homeScore == null && result is String && result.contains(':')) {
           final parts = result.split(':');
           if (parts.length == 2) {
             homeScore = int.tryParse(parts[0].trim());
             awayScore = int.tryParse(parts[1].trim());
           }
        }
        
        if (dateStr != null && home != null && away != null) {
          // Parse date
          // format usually YYYY-MM-DD
          DateTime? date;
          try {
             date = DateTime.parse('$dateStr ${timeStr ?? "00:00"}');
          } catch (_) {}
          
          if (date != null) {
            results.add(ScrapedMatchResult(
              date: date,
              homeTeam: home,
              awayTeam: away,
              homeScore: homeScore,
              awayScore: awayScore,
            ));
          }
        }
      } catch (e) {
        // skip malformed
      }
    }
    return results;
  }
}

class ScrapedMatchResult {
  final DateTime date;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;

  ScrapedMatchResult({
    required this.date,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
  });
  
  bool get hasResult => homeScore != null && awayScore != null;
}

class ScrapedPlayer {
  final String name;
  final int? number;

  ScrapedPlayer({required this.name, this.number});
}

extension RosterScraping on HandballNetScraper {
  /// Fetches the roster from a handball.net team page (e.g., .../aufstellung or main page).
  Future<List<ScrapedPlayer>> fetchTeamRoster(String teamUrl) async {
    try {
      final response = await http.get(Uri.parse(teamUrl));
      if (response.statusCode != 200) return [];

      final html = response.body;
      final jsonRegex = RegExp(r'<script id="__NEXT_DATA__" type="application/json">(.+?)</script>');
      final match = jsonRegex.firstMatch(html);

      if (match != null) {
        final jsonStr = match.group(1)!;
        final json = jsonDecode(jsonStr);
        
        final props = json['props'] as Map<String, dynamic>?;
        final pageProps = props?['pageProps'] as Map<String, dynamic>?;
        
        // Search for players/squad
        final playersData = _findPlayersList(pageProps);
        if (playersData != null) {
          return _parsePlayers(playersData);
        }
      }
    } catch (e) {
      print('Error scraping roster: $e');
    }
    return [];
  }

  List<dynamic>? _findPlayersList(Map<String, dynamic>? root) {
    if (root == null) return null;
    
    // Check 'team' -> 'players' / 'squad'
    if (root.containsKey('team')) {
      final team = root['team'];
      if (team is Map) {
         if (team['players'] is List) return team['players'];
         if (team['squad'] is List) return team['squad'];
         // Sometimes it's in a dedicated 'roster' object
      }
    }
    
    // Sometimes root['players'] exists directly
    if (root['players'] is List) return root['players'];

    return null;
  }

  List<ScrapedPlayer> _parsePlayers(List<dynamic> rawPlayers) {
    final players = <ScrapedPlayer>[];
    for (final p in rawPlayers) {
      // Structure varies: { firstName: "Max", lastName: "Mustermann", jerseyNr: 12 }
      // Or: { name: "Max Mustermann", number: 12 }
      
      String? name;
      int? number;
      
      if (p['name'] != null) {
        name = p['name'];
      } else if (p['firstName'] != null || p['lastName'] != null) {
        name = '${p['firstName'] ?? ""} ${p['lastName'] ?? ""}'.trim();
      }
      
      if (p['jerseyNr'] != null) {
        number = int.tryParse(p['jerseyNr'].toString());
      } else if (p['number'] != null) {
        number = int.tryParse(p['number'].toString());
      }

      if (name != null && name.isNotEmpty) {
        players.add(ScrapedPlayer(name: name, number: number));
      }
    }
    return players;
  }
}
