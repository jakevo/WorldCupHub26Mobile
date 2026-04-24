// Data models mirroring the Ember app's tournament-data shape. These
// decode responses from the existing Cloudflare Worker proxy so the
// mobile app shares the same backend with no server changes.

class Team {
  final int? id;
  final String? group;
  final int? pot;
  final String name;
  final String fifaCode;
  final String iso2;
  final String flag;
  final String? logo;
  final String? confederation;

  Team({
    this.id,
    this.group,
    this.pot,
    required this.name,
    required this.fifaCode,
    required this.iso2,
    required this.flag,
    this.logo,
    this.confederation,
  });

  factory Team.fromJson(Map<String, dynamic> j) => Team(
        id: j['id'] as int?,
        group: j['group'] as String?,
        pot: j['pot'] as int?,
        name: (j['name'] ?? '') as String,
        fifaCode: (j['fifaCode'] ?? '') as String,
        iso2: (j['iso2'] ?? '') as String,
        flag: (j['flag'] ?? '') as String,
        logo: j['logo'] as String?,
        confederation: j['confederation'] as String?,
      );
}

class Match {
  final String id;
  final String date;
  final String? time;
  final String? group;
  final String venue;
  final String city;
  final String team1;
  final String team2;
  final String? team1Code;
  final String? team2Code;
  final String? team1Flag;
  final String? team2Flag;
  final int? score1;
  final int? score2;
  final bool played;

  Match({
    required this.id,
    required this.date,
    this.time,
    this.group,
    required this.venue,
    required this.city,
    required this.team1,
    required this.team2,
    this.team1Code,
    this.team2Code,
    this.team1Flag,
    this.team2Flag,
    this.score1,
    this.score2,
    required this.played,
  });

  factory Match.fromJson(Map<String, dynamic> j) => Match(
        id: j['id'].toString(),
        date: (j['date'] ?? '') as String,
        time: j['time'] as String?,
        group: j['group'] as String?,
        venue: (j['venue'] ?? '') as String,
        city: (j['city'] ?? '') as String,
        team1: (j['team1'] ?? '') as String,
        team2: (j['team2'] ?? '') as String,
        team1Code: j['team1Code'] as String?,
        team2Code: j['team2Code'] as String?,
        team1Flag: j['team1Flag'] as String?,
        team2Flag: j['team2Flag'] as String?,
        score1: j['score1'] as int?,
        score2: j['score2'] as int?,
        played: (j['played'] ?? false) as bool,
      );
}

class Venue {
  final String stadium;
  final String city;
  final String country;
  final int capacity;
  final String? imageUrl;
  final int? yearOpened;
  final String? surface;
  final String? tenant;
  final String? blurb;

  Venue({
    required this.stadium,
    required this.city,
    required this.country,
    required this.capacity,
    this.imageUrl,
    this.yearOpened,
    this.surface,
    this.tenant,
    this.blurb,
  });

  factory Venue.fromJson(Map<String, dynamic> j) => Venue(
        stadium: (j['stadium'] ?? '') as String,
        city: (j['city'] ?? '') as String,
        country: (j['country'] ?? '') as String,
        capacity: (j['capacity'] ?? 0) as int,
        imageUrl: j['imageUrl'] as String?,
        yearOpened: j['yearOpened'] as int?,
        surface: j['surface'] as String?,
        tenant: j['tenant'] as String?,
        blurb: j['blurb'] as String?,
      );
}

class Tournament {
  final List<Team> teams;
  final List<Match> matches;
  final List<Venue> venues;

  Tournament({required this.teams, required this.matches, required this.venues});

  factory Tournament.fromJson(Map<String, dynamic> j) => Tournament(
        teams: (j['teams'] as List? ?? [])
            .map((t) => Team.fromJson(t as Map<String, dynamic>))
            .toList(),
        matches: (j['matches'] as List? ?? [])
            .map((m) => Match.fromJson(m as Map<String, dynamic>))
            .toList(),
        venues: (j['venues'] as List? ?? [])
            .map((v) => Venue.fromJson(v as Map<String, dynamic>))
            .toList(),
      );
}
