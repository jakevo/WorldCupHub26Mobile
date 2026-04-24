# World Cup Hub 26 — Mobile

Flutter companion to the web app at [worldcuphub2026.com](https://worldcuphub2026.com). Shares the same bundled tournament data (`assets/data.json`) and will eventually share the Cloudflare Worker proxy for live fixtures.

Primary goal: learning project. Not planned for the App Store / Play Store.

## Stack

- Flutter 3.41 · Dart 3
- `provider` for state (ChangeNotifier)
- `go_router` for navigation
- `http` + `intl` + `cached_network_image`

## Structure

```
lib/
  main.dart              app entry, Provider wiring
  theme.dart             colors + text styles mirroring the web app
  router.dart            go_router with 5 top-level routes
  models/                data classes (Team, Match, Venue, Tournament)
  providers/             ChangeNotifier holding the loaded tournament
  services/              (placeholder) worker-proxy client
  widgets/app_shell.dart bottom-nav scaffold every screen uses
  features/
    home/                hero + next-matches list
    schedule/            stub
    groups/              stub
    bracket/             stub
    venues/              list of 16 host venues
assets/data.json         copied from the Ember web repo
```

## Running

```sh
flutter pub get
flutter run -d chrome   # fastest loop, no Android Studio needed
```

For Android emulator, install Android Studio then run `flutter doctor` to confirm the SDK is detected.

## Related

- Web app repo: [jakevo/Worlcup2018Schedule](https://github.com/jakevo/Worlcup2018Schedule)
- Worker proxy: `wc2026-proxy.javoucsd.workers.dev` (separate codebase)
