# VoltGuard — Bootstrap Guide

Run these on your own machine (Flutter SDK installed, network access for
`pub get`/Firebase). This package is the *overlay* — files generated here
replace the defaults `flutter create` produces.

## 1. Initialize the Flutter project

```bash
flutter create \
  --org com.voltguard \
  --project-name voltguard \
  --platforms android,ios,web \
  voltguard

cd voltguard
```

## 2. Overlay this package

Copy the contents of this delivered package into the new project root,
**overwriting** the default `pubspec.yaml` and `lib/main.dart`:

```bash
# from inside the unzipped bootstrap package, with $PROJECT pointing at
# the folder created in step 1
cp -r lib "$PROJECT/"
cp pubspec.yaml "$PROJECT/"
cp -r scripts "$PROJECT/"
```

## 3. Create the full clean-architecture folder tree

This creates every `features/*`, `repositories/`, `models/*`, and
`services/` directory from the approved Implementation Architecture (most
are empty with a `.gitkeep` until their phase in the build order arrives):

```bash
chmod +x scripts/create_structure.sh
./scripts/create_structure.sh
```

## 4. Install dependencies

```bash
flutter pub get
```

## 5. Connect Firebase (required — `lib/firebase_options.dart` is a placeholder)

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Select/create your VoltGuard Firebase project and the platforms from step
1. This **overwrites** `lib/firebase_options.dart` with real credentials —
do not hand-edit the placeholder values yourself.

## 6. Run it

```bash
flutter run
```

You should land on the Splash placeholder, and can navigate to `/login`
and `/blocked` (see `lib/core/routing/app_router.dart`) to confirm
`go_router` is wired correctly. Nothing here talks to live data yet — that
starts with the service/repository layer per Implementation Architecture
§5 and §8.

## Notes on what's deliberately deferred

- **No feature screens.** Every route points at a shared `PlaceholderScreen`
  — swap each `builder:` as its screen lands, in the order given in the
  Implementation Architecture's §16 build order.
- **No `freezed`/`riverpod_generator` codegen yet.** `build_runner` and the
  codegen packages are already in `pubspec.yaml` for when the model layer
  (§10) and family providers (§5) are built — running `dart run
  build_runner build --delete-conflicting-outputs` isn't needed until then.
- **`Failure`/`Result` are hand-written**, not generated, for the same
  reason — zero codegen required to get this foundation compiling.
- **Riverpod setup here is just `ProviderScope` + `AppProviderObserver` +
  the router provider.** Real providers (auth state, repositories,
  engine-output streams) start arriving in the data-backbone phase.
