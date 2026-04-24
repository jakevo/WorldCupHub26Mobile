import 'package:flutter/material.dart';
import '../../widgets/app_shell.dart';

class BracketScreen extends StatelessWidget {
  const BracketScreen({super.key});

  @override
  Widget build(BuildContext context) => const AppShell(
        title: 'Knockout bracket',
        currentIndex: 3,
        child: Center(child: Text('Bracket — coming soon')),
      );
}
