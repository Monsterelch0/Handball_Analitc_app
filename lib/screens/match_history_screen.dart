import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/database.dart';
import '../providers/database_provider.dart';
import '../providers/settings_provider.dart';
import 'match_setup_screen.dart';

/// Shows past matches with scores and dates.
class MatchHistoryScreen extends ConsumerStatefulWidget {
  const MatchHistoryScreen({super.key});

  @override
  ConsumerState<MatchHistoryScreen> createState() => _MatchHistoryScreenState();
}

class _MatchHistoryScreenState extends ConsumerState<MatchHistoryScreen> {
  late final AppDatabase _db;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _db = DatabaseProvider.of(context);
  }

  @override
  Widget build(BuildContext context) {
    final homeTeamId = ref.watch(homeTeamIdProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Spielverlauf')),
      body: StreamBuilder<List<Matche>>(
        stream: _db.matchDao.watchAllMatches(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final matches = snapshot.data ?? [];

          if (matches.isEmpty) {
            return _buildEmptyState();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: matches.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) =>
                _buildMatchCard(matches[index], homeTeamId),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.sports_handball_rounded,
              size: 64, color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 16),
          Text('Noch keine Spiele',
              style: TextStyle(
                  fontSize: 16, color: Colors.white.withValues(alpha: 0.3))),
          const SizedBox(height: 8),
          Text('Abgeschlossene Spiele erscheinen hier',
              style: TextStyle(
                  fontSize: 13, color: Colors.white.withValues(alpha: 0.15))),
        ],
      ),
    );
  }

  Widget _buildMatchCard(Matche match, String? homeTeamId) {
    final dateStr = DateFormat('dd.MM.yyyy – HH:mm').format(match.matchDate);
    final statusColor = match.status == 'finished'
        ? const Color(0xFF10B981)
        : match.status == 'live'
            ? const Color(0xFFEF4444)
            : const Color(0xFFF59E0B);

    final isMyMatch =
        (homeTeamId != null) && (match.homeTeamId == homeTeamId || match.awayTeamId == homeTeamId);

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isMyMatch
              ? const Color(0xFF00E5FF).withValues(alpha: 0.5)
              : Colors.white.withValues(alpha: 0.06),
          width: isMyMatch ? 1.5 : 1,
        ),
      ),
      color: const Color(0xFF161B22),
      elevation: isMyMatch ? 4 : 0,
      shadowColor: const Color(0xFF00E5FF).withValues(alpha: 0.2),
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () {
          // If match is planned, open setup
          if (match.status != 'finished') {
             Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MatchSetupScreen(
                  initialHomeTeamId: match.homeTeamId,
                  initialAwayTeamId: match.awayTeamId,
                ),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          // Date + Status
          Row(
            children: [
              Text(dateStr,
                  style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.4))),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: statusColor.withValues(alpha: 0.15),
                ),
                child: Text(
                  match.status == 'finished'
                      ? 'Beendet'
                      : match.status == 'live'
                          ? 'Live'
                          : 'Geplant',
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Score line
          Row(
            children: [
              // Home team
              Expanded(
                child: FutureBuilder<Team?>(
                  future: _db.teamDao.getTeamById(match.homeTeamId),
                  builder: (ctx, snap) {
                    final name = snap.data?.name ?? '?';
                    final isMe = match.homeTeamId == homeTeamId;
                    return Text(name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              isMe ? FontWeight.w900 : FontWeight.w600,
                          color: isMe ? const Color(0xFF00E5FF) : null,
                        ),
                        textAlign: TextAlign.right);
                  },
                ),
              ),
              // Score
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '${match.homeScore} : ${match.awayScore}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
              ),
              // Away team
              Expanded(
                child: FutureBuilder<Team?>(
                  future: _db.teamDao.getTeamById(match.awayTeamId),
                  builder: (ctx, snap) {
                    final name = snap.data?.name ?? '?';
                    final isMe = match.awayTeamId == homeTeamId;
                    return Text(name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              isMe ? FontWeight.w900 : FontWeight.w600,
                          color: isMe ? const Color(0xFF00E5FF) : null,
                        ));
                  },
                ),
              ),
            ],
          ),

          // Venue
          if (match.venue != null && match.venue!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      size: 12, color: Colors.white.withValues(alpha: 0.3)),
                  const SizedBox(width: 4),
                  Text(match.venue!,
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.3))),
                ],
              ),
            ),
        ],
      ),
    ),
      ),
    );
  }
}
