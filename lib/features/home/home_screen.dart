import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/tournament.dart';
import '../../providers/tournament_provider.dart';
import '../../theme.dart';
import '../../widgets/app_shell.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TournamentProvider>();
    final data = provider.data;

    return AppShell(
      title: '48 nations · 16 cities · 104 matches',
      currentIndex: 0,
      child: RefreshIndicator(
        onRefresh: () => context.read<TournamentProvider>().load(),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (provider.loading)
              const Center(child: Padding(
                padding: EdgeInsets.all(40),
                child: CircularProgressIndicator(),
              ))
            else if (provider.error != null)
              _errorCard(provider.error!)
            else if (data != null) ...[
              _heroCard(data.teams.length, data.matches.length, data.venues.length),
              const SizedBox(height: 20),
              Text('Next matches',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              for (final m in data.matches.take(5)) _matchTile(m),
            ] else
              const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Widget _heroCard(int teams, int matches, int venues) => Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [WcColors.ink, WcColors.ink2],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('11 JUN – 19 JUL 2026',
                style: TextStyle(
                    color: WcColors.gold,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    fontSize: 11)),
            const SizedBox(height: 8),
            const Text('One cup.\nOne world.',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    height: 1.1)),
            const SizedBox(height: 20),
            Row(
              children: [
                _stat('$teams', 'Teams'),
                _stat('$matches', 'Matches'),
                _stat('$venues', 'Venues'),
              ],
            ),
          ],
        ),
      );

  Widget _stat(String num, String label) => Expanded(
        child: Column(
          children: [
            Text(num,
                style: const TextStyle(
                    color: WcColors.gold,
                    fontSize: 24,
                    fontWeight: FontWeight.w900)),
            Text(label,
                style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      );

  Widget _matchTile(Match m) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: WcColors.surface,
          border: Border.all(color: WcColors.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: WcColors.accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(m.group ?? '',
                  style: const TextStyle(
                      color: WcColors.accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text('${m.team1} vs ${m.team2}',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            Text(m.time ?? '',
                style: const TextStyle(
                    color: WcColors.muted,
                    fontWeight: FontWeight.w600,
                    fontSize: 12)),
          ],
        ),
      );

  Widget _errorCard(String err) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text('Failed to load tournament data:\n$err',
            style: TextStyle(color: Colors.red.shade900)),
      );
}
