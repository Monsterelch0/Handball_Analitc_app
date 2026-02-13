import 'dart:convert';
import 'package:http/http.dart' as http;

class Handball4AllService {
  static const String _baseUrl = 'https://spo.handball4all.de/service/if_g_json.php';

  /// Fetches schedule and results for a specific club and organization.
  /// [clubId] (cl): e.g. 45906
  /// [orgId] (og): e.g. 3 (HVW), 4 (BHV)
  Future<H4AData> fetchClubData(String clubId, String orgId) async {
    // cmd=ps means "Plan & Score"
    final uri = Uri.parse('$_baseUrl?ca=0&cl=$clubId&cmd=ps&og=$orgId');
    
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        // Response is often a JSON array wrapper: [{"content": {...}}] or just object
        final decoded = jsonDecode(response.body);
        
        Map<String, dynamic>? content;
        if (decoded is List && decoded.isNotEmpty) {
           content = decoded[0]['content'];
        } else if (decoded is Map<String, dynamic>) {
           content = decoded['content'] ?? decoded;
        }

        if (content != null) {
          return H4AData.fromJson(content);
        }
      }
    } catch (e) {
      print('H4A Data Fetch Error: $e');
    }
    return H4AData.empty();
  }
}

class H4AData {
  final List<H4AGame> futureGames;
  final List<H4AGame> pastGames;

  H4AData({required this.futureGames, required this.pastGames});

  factory H4AData.fromJson(Map<String, dynamic> json) {
    final future = <H4AGame>[];
    final past = <H4AGame>[];

    if (json['futureGames'] != null && json['futureGames']['games'] is List) {
      for (var g in json['futureGames']['games']) {
        future.add(H4AGame.fromJson(g, isPast: false));
      }
    }
    
    if (json['pastGames'] != null && json['pastGames']['games'] is List) {
      for (var g in json['pastGames']['games']) {
        past.add(H4AGame.fromJson(g, isPast: true));
      }
    }

    return H4AData(futureGames: future, pastGames: past);
  }
  
  factory H4AData.empty() => H4AData(futureGames: [], pastGames: []);
}

class H4AGame {
  final String date; // "14.10.23"
  final String time; // "18:00"
  final String homeTeam;
  final String guestTeam;
  final int? homeScore;
  final int? guestScore;
  final String? gym;
  final bool isPast;

  H4AGame({
    required this.date,
    required this.time,
    required this.homeTeam,
    required this.guestTeam,
    this.homeScore,
    this.guestScore,
    this.gym,
    required this.isPast,
  });

  factory H4AGame.fromJson(Map<String, dynamic> json, {required bool isPast}) {
    // H4A keys often: gDate, gTime, gHomeTeam, gGuestTeam, gGymnasium
    // Past: gHomePoints, gGuestPoints
    
    return H4AGame(
      date: json['gDate'] ?? '',
      time: json['gTime'] ?? '',
      homeTeam: json['gHomeTeam'] ?? '',
      guestTeam: json['gGuestTeam'] ?? '',
      gym: json['gGymnasium'],
      isPast: isPast,
      homeScore: isPast ? int.tryParse(json['gHomePoints']?.toString() ?? '') : null,
      guestScore: isPast ? int.tryParse(json['gGuestPoints']?.toString() ?? '') : null,
    );
  }
  
  DateTime? get parsedDateTime {
     try {
       // Format usually dd.MM.yy 
       final parts = date.split('.');
       if (parts.length == 3) {
         final d = int.parse(parts[0]);
         final m = int.parse(parts[1]);
         final y = 2000 + int.parse(parts[2]); // assume 21st century
         
         final timeParts = time.split(':');
         if (timeParts.length == 2) {
            final hr = int.parse(timeParts[0]);
            final min = int.parse(timeParts[1]);
            return DateTime(y, m, d, hr, min);
         }
       }
     } catch (_) {}
     return null;
  }
}
