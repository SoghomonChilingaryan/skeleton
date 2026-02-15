enum MassLogType { info, error, warning }

/// Minimal logger contract.
///
/// SDK-specific crash reporting/logging (Crashlytics/Sentry/etc.) should be
/// implemented behind DI (often in `packages/*`).
abstract class ILogger {
  void m(
    String message, {
    MassLogType type = MassLogType.info,
  });

  void appCrash(
    Object e,
    StackTrace stackTrace, {
    String? message,
  });

  void e(
    Object e,
    StackTrace stackTrace, {
    String? message,
  });
}
