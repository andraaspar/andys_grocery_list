import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// The language the app is shown in: the first of the phone's languages
/// that the app is translated to, else English. Numbers follow their own
/// locale, chosen in Settings.
Locale appLocale(List<Locale> systemLocales) =>
    basicLocaleListResolution(systemLocales, AppLocalizations.supportedLocales);

/// The app's texts in [locale], for code outside the widget tree.
AppLocalizations appStrings(Locale locale) => lookupAppLocalizations(locale);

extension AppStringsContext on BuildContext {
  /// The app's texts. English when no [AppLocalizations] are provided, as
  /// in tests that build a widget on its own.
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ??
      lookupAppLocalizations(const Locale('en'));
}
