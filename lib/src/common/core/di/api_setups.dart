import 'di_container.dart';

/// Optional API setup module.
///
/// Intentionally empty in skeleton: not every project uses Dio/Sentry/etc. in
/// the first iteration.
///
/// When you need server API:
/// - add a HTTP client dependency (e.g. Dio) to `pubspec.yaml`
/// - register the base client + interceptors here
/// - register API clients (often implemented in `packages/*`) behind domain
///   contracts and expose only the contracts to the app.
Future<void> apiSetups(DiContainer container) async {}

