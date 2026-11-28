# tasks

Flutter app for [dartpedia](https://github.com/gabrieldasneves/dartpedia).

Requires the Flutter SDK with Dart `^3.13.7`.

## Run

From the `tasks` directory:

```bash
flutter pub get
flutter run
```

The login screen is still in `lib/main.dart`. The other files under `lib/` are empty placeholders.

## Layout

The `lib/` folder is organized by feature. Each feature keeps its own screens and data. Shared app setup stays in `app/`. Inside a feature, `presentation/` is the UI and `data/` is where that feature loads or saves data.

| Path | Role |
| --- | --- |
| `lib/main.dart` | App entrypoint |
| `lib/app/` | App shell: theme and routes |
| `lib/features/auth/` | Login screen, its state, and auth data |
| `lib/features/tasks/` | Tasks screen and tasks data |
| `test/` | Tests |
