import 'package:flutter/material.dart';
import '../../widgets/app_shell.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AppShell(
        title: 'Group stage',
        currentIndex: 2,
        child: Center(child: Text('Groups — coming soon')),
      );
}
