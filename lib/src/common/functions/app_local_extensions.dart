import 'package:flutter/widgets.dart';

import '../../features/settings/domain/app_locals.dart';

extension AppLocalToFlutterLocaleX on AppLocal {
  Locale get toFlutterLocale => Locale(languageCode, regionCode);
}

