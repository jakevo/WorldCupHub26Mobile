import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/tournament_provider.dart';
import 'router.dart';
import 'theme.dart';

void main() {
  runApp(const WorldCupHubApp());
}

class WorldCupHubApp extends StatelessWidget {
  const WorldCupHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TournamentProvider()..load(),
      child: MaterialApp.router(
        title: 'World Cup 26',
        theme: buildLightTheme(),
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
