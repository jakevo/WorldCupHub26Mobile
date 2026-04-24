import 'package:flutter/material.dart';
import '../../widgets/app_shell.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) => const AppShell(
        title: 'Match schedule',
        currentIndex: 1,
        child: Center(child: Text('Schedule — coming in phase 2')),
      );
}
