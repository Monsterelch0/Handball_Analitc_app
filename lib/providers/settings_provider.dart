import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists and exposes the ID of the user's "Home Team".
/// This is used to auto-select sides in matches and highlight the team.
class HomeTeamIdNotifier extends AsyncNotifier<String?> {
  static const _key = 'home_team_id';

  @override
  Future<String?> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  Future<void> setHomeTeamId(String? id) async {
    final prefs = await SharedPreferences.getInstance();
    if (id == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, id);
    }
    state = AsyncData(id);
  }
}

final homeTeamIdProvider = AsyncNotifierProvider<HomeTeamIdNotifier, String?>(() {
  return HomeTeamIdNotifier();
});
