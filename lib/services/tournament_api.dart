import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/tournament.dart';

/// Loads bundled static data from assets/data.json. In a future iteration
/// this service will also hit the Cloudflare Worker proxy for live
/// fixture scores, but static groups/venues/teams come from the JSON
/// bundled with the app (same shape as the web app's public/data.json).
class TournamentApi {
  TournamentApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  // Same proxy the Ember web app uses. Live fixture scores will come
  // from here once the fixtures endpoint is wired up.
  static const String workerProxyUrl =
      'https://wc2026-proxy.javoucsd.workers.dev';

  Future<Tournament> loadStatic() async {
    // For the very first iteration we load the static data bundled in
    // the app assets. Copy public/data.json from the Ember repo into
    // assets/data.json and register it in pubspec.yaml to use this.
    final response = await _client.get(Uri.parse('assets/data.json'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load static data: ${response.statusCode}');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return Tournament.fromJson(decoded);
  }

  void dispose() => _client.close();
}
