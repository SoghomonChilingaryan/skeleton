import 'dart:developer' as developer;

import 'analytics.dart';
import 'logger.dart';

/// Default logger/analytics implementation for skeleton.
///
/// Does not depend on external SDKs. For Crashlytics/Sentry/Firebase Analytics,
/// provide another implementation behind DI (often in `packages/*`).
class AppLogger implements ILogger, IAnalytics {
  @override
  void m(String message, {MassLogType type = MassLogType.info}) {
    developer.log('[${type.name}] $message', name: 'app');
  }

  @override
  void appCrash(Object e, StackTrace stackTrace, {String? message}) {
    developer.log(
      message ?? 'appCrash',
      name: 'app',
      error: e,
      stackTrace: stackTrace,
      level: 1200,
    );
  }

  @override
  void e(Object e, StackTrace stackTrace, {String? message}) {
    developer.log(
      message ?? 'error',
      name: 'app',
      error: e,
      stackTrace: stackTrace,
      level: 1000,
    );
  }

  @override
  void onScreenOpened(String screenName) {
    logEvent('${screenName}_screen_opened');
  }

  @override
  void onScreenBack(String screenName) {
    logEvent('${screenName}_screen_back');
  }

  @override
  void logEvent(String eventName, [Map<String, String>? parameters]) {
    developer.log(
      'event=$eventName params=${parameters ?? const {}}',
      name: 'analytics',
    );
  }

  @override
  Future<void> addCollection({
    required String collection,
    String? documentId,
    required Map<String, dynamic> data,
    bool merge = false,
  }) async {
    developer.log(
      'addCollection collection=$collection documentId=$documentId merge=$merge data=$data',
      name: 'analytics',
    );
  }
}

