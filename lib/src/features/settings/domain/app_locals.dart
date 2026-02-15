enum AppLocal {
  en,
  ar,
  hy,
  pt,
  de,
  fr,
  es,
  it,
  tr;

  String get languageCode {
    switch (this) {
      case AppLocal.en:
        return 'en';
      case AppLocal.ar:
        return 'ar';
      case AppLocal.hy:
        return 'hy';
      case AppLocal.pt:
        return 'pt';
      case AppLocal.de:
        return 'de';
      case AppLocal.fr:
        return 'fr';
      case AppLocal.es:
        return 'es';
      case AppLocal.it:
        return 'it';
      case AppLocal.tr:
        return 'tr';
    }
  }

  String get regionCode {
    switch (this) {
      case AppLocal.en:
        return 'US';
      case AppLocal.ar:
        return 'SA';
      case AppLocal.hy:
        return 'AM';
      case AppLocal.pt:
        return 'BR';
      case AppLocal.de:
        return 'DE';
      case AppLocal.fr:
        return 'FR';
      case AppLocal.es:
        return 'ES';
      case AppLocal.it:
        return 'IT';
      case AppLocal.tr:
        return 'TR';
    }
  }

  static AppLocal fromLanguageCode(String languageCode) {
    for (final value in AppLocal.values) {
      if (value.languageCode == languageCode) return value;
    }
    return AppLocal.en;
  }
}

