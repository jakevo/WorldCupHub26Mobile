import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/tournament_provider.dart';
import '../../theme.dart';
import '../../widgets/app_shell.dart';

class VenuesScreen extends StatelessWidget {
  const VenuesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.watch<TournamentProvider>().data;
    final venues = data?.venues ?? [];

    return AppShell(
      title: 'Host venues',
      currentIndex: 4,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: venues.length,
        itemBuilder: (ctx, i) {
          final v = venues[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(v.stadium,
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text('${v.city} · ${v.country} · ${v.capacity} seats',
                    style: const TextStyle(color: WcColors.muted)),
              ),
              trailing: const Icon(Icons.chevron_right, color: WcColors.muted),
            ),
          );
        },
      ),
    );
  }
}
