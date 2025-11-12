Purpose

- Showcase a minimal Flutter UI with Material 3, animated state, and small navigation.

Scope

- Applies to the `simple_counter_plus` project only.

Architecture

- Entry (`lib/main.dart`):
  - `MyApp` holds theme state and provides `ThemeMode`.
  - `MyHomePage` (stateful) owns the counter and recent tap timestamps.
  - `StatsScreen` reads immutable data via constructor.
- State: Local widget state only; no external storage or services.
- Navigation: `Navigator.push` with `MaterialPageRoute`.

Conventions

- Keep UI logic in widgets; avoid side effects in build.
- Prefer small widget methods/Stateless widgets if UI grows.
- No `print`; rely on devtools/logging if needed.
- Follow lints in `analysis_options.yaml`.

Commands

- `flutter pub get`
- `flutter analyze`
- `flutter test`
- `flutter run`

PR Tips

- Keep changes focused; update README if behavior changes.
- Add screenshots/GIFs when tweaking visuals.

