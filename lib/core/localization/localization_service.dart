import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:gas_flutter/l10n/app_localizations.dart';

interface class ILocalizationService {
  Iterable<LocalizationsDelegate<dynamic>> get localizationsDelegates =>
      <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate, // Add this line
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  Iterable<Locale> get supportedLocales => <Locale>[
        const Locale('en', 'US'),
        const Locale('ne', 'NP'),
      ];

  Locale getCurrentLocales(bool isEng) {
    return isEng ? supportedLocales.first : supportedLocales.last;
  }
}

class LocalizationService extends ILocalizationService {}
