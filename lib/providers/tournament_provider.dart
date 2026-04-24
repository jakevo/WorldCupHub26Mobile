import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';

import '../models/tournament.dart';

/// ChangeNotifier that holds the tournament data for the whole app.
/// Screens subscribe via `context.watch<TournamentProvider>()` and
/// rebuild when `notifyListeners()` fires.
class TournamentProvider extends ChangeNotifier {
  Tournament? _data;
  bool _loading = false;
  String? _error;

  Tournament? get data => _data;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load() async {
    if (_loading) return;
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      // Asset bundle load — see pubspec.yaml for the assets entry.
      final raw = await rootBundle.loadString('assets/data.json');
      final json = jsonDecode(raw) as Map<String, dynamic>;
      _data = Tournament.fromJson(json);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
