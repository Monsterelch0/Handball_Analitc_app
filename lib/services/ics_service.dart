import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class IcsService {
  /// Fetches ICS content from the given [url] and returns a list of parsed matches.
  Future<List<ParsedMatch>> fetchAndParseIcs(String url) async {
    // Handle webcal:// protocol by replacing it with https://
    if (url.startsWith('webcal://')) {
      url = url.replaceFirst('webcal://', 'https://');
    }
    
    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception('Failed to load ICS file: ${response.statusCode}');
    }

    final icsContent = response.body;
    return _parseIcsContent(icsContent);
  }

  List<ParsedMatch> _parseIcsContent(String content) {
    final List<ParsedMatch> matches = [];
    final lines = content.split(RegExp(r'\r\n|\r|\n'));

    String? uid;
    String? dtStart;
    String? summary;
    String? description;
    String? location;
    bool inEvent = false;

    for (var line in lines) {
      if (line == 'BEGIN:VEVENT') {
        inEvent = true;
        uid = null;
        dtStart = null;
        summary = null;
        description = null;
        location = null;
        continue;
      }

      if (line == 'END:VEVENT') {
        inEvent = false;
        if (uid != null && dtStart != null && summary != null) {
          final date = _parseDate(dtStart);
          if (date != null) {
            final (home, away, homeScore, awayScore) = _parseSummary(summary, description);
            matches.add(ParsedMatch(
              uid: uid,
              date: date,
              homeTeam: home,
              awayTeam: away,
              homeScore: homeScore,
              awayScore: awayScore,
              location: location ?? '',
              description: description,
            ));
          }
        }
        continue;
      }

      if (inEvent) {
        if (line.startsWith('UID:')) {
          uid = line.substring(4).trim();
        } else if (line.startsWith('DTSTART')) {
          // Can be DTSTART: or DTSTART;TZID=...:
          final parts = line.split(':');
          if (parts.length > 1) {
            dtStart = parts.skip(1).join(':').trim();
          }
        } else if (line.startsWith('DESCRIPTION:')) {
          description = line.substring(12).trim();
        } else if (line.startsWith('SUMMARY:')) {
          summary = line.substring(8).trim();
        } else if (line.startsWith('LOCATION:')) {
          location = line.substring(9).trim();
          // Handle escaped commas if necessary, strictly speaking ICS uses \,
          location = location.replaceAll(r'\,', ',');
        }
      }
    }

    matches.sort((a, b) => a.date.compareTo(b.date));
    return matches;
  }

  DateTime? _parseDate(String dtStart) {
    // Format: 20230826T180000 or 20230826T180000Z
    try {
      if (dtStart.length >= 8) { // Basic check
         // Clean TZ info if present loosely
         final clean = dtStart.replaceAll(RegExp(r'Z$'), '').split(';').last.split(':').last;
         if (clean.length >= 15 && clean.contains('T')) {
             final y = int.parse(clean.substring(0, 4));
             final m = int.parse(clean.substring(4, 6));
             final d = int.parse(clean.substring(6, 8));
             final h = int.parse(clean.substring(9, 11));
             final min = int.parse(clean.substring(11, 13));
             return DateTime(y, m, d, h, min);
         }
      }
    } catch (e) {
      print('Error parsing date: $dtStart');
    }
    return null;
  }

  (String, String, int?, int?) _parseSummary(String summary, String? description) {
    // "Team A - Team B" or "Team A - Team B (25:22)"
    int? homeScore;
    int? awayScore;
    String rawTeams = summary;

    // Check for score at end of SUMMARY: (12:34)
    final scoreRegex = RegExp(r'\((\d+):(\d+)\)');
    var scoreMatch = scoreRegex.firstMatch(summary);
    
    // If not in summary, check description
    if (scoreMatch == null && description != null) {
        scoreMatch = scoreRegex.firstMatch(description);
    }

    if (scoreMatch != null) {
      homeScore = int.tryParse(scoreMatch.group(1)!);
      awayScore = int.tryParse(scoreMatch.group(2)!);
      
      // Only remove from summary if it was IN the summary
      if (summary.contains(scoreMatch.group(0)!)) {
          final idx = summary.indexOf(scoreMatch.group(0)!);
          rawTeams = summary.substring(0, idx).trim();
      }
    }

    if (rawTeams.contains(' - ')) {
      final parts = rawTeams.split(' - ');
      if (parts.length >= 2) {
        return (parts[0].trim(), parts[1].trim(), homeScore, awayScore);
      }
    }
    return (rawTeams, '', homeScore, awayScore);
  }
}

class ParsedMatch {
  final String uid;
  final DateTime date;
  final String homeTeam;
  final String awayTeam;
  final String location;
  final int? homeScore;
  final int? awayScore;
  final String? description;

  ParsedMatch({
    required this.uid,
    required this.date,
    required this.homeTeam,
    required this.awayTeam,
    this.location = '',
    this.homeScore,
    this.awayScore,
    this.description,
  });
}
