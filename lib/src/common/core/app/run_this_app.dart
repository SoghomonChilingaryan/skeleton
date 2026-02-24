import 'dart:async';

import 'package:flutter/material.dart';

import '../config/app_config.dart';
import 'app.dart';

Future<void> runThisApp(AppConfig appConfig) async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      // await SentryFlutter.init((options) {
      //   options
      //     ..dsn = appConfig.sentryUrl
      //     ..attachScreenshot = false
      //     ..attachViewHierarchy = false
      //     // Setting up a list of ignored errors
      //     ..ignoreErrors = [
      //       'App hanging',
      //       'LateError',
      //       'PlatformException(VideoError, Failed to load video: resource unavailable)',
      //       'Bad state: Cannot add new events after calling close',
      //     ]
      //     // Reduce the limit to reduce the amount of data
      //     ..maxAttachmentSize = 1
      //     /// Disable logging of `print()` and `debugPrint` calls in breadcrumbs
      //     ..enablePrintBreadcrumbs = false
      //     //Disables native error collection
      //     ..enableNativeCrashHandling = false
      //     //Disables auto-performance tracking
      //     ..enableAutoPerformanceTracing = false;
      // }, appRunner: () => runApp(App(appConfig: appConfig)));
      runApp(App(appConfig: appConfig));
    },
    (exception, stackTrace) async {
      // FirebaseCrashlytics.instance.recordError(exception, stackTrace);
    },
  );
}
