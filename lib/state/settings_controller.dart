import 'package:flutter/widgets.dart';
import 'package:intl/number_symbols_data.dart';

import '../l10n/l10n.dart';
import '../model/locale_names.dart';
import '../storage/settings.dart';
import '../ui/display_options.dart';

/// The settings that change how the app looks or reads numbers.
///
/// The app language and the number locale are the ones chosen in Settings,
/// or else follow the system (plan §7). The owner calls
/// [systemLocaleChanged] from `didChangeLocales`.
class SettingsController extends ChangeNotifier {
  SettingsController(
    this._settings, {
    String Function()? systemLocale,
    List<Locale> Function()? systemLocales,
  }) : _systemLocale = systemLocale ?? _platformLocale,
       _systemLocales = systemLocales ?? _platformLocales;

  static String _platformLocale() =>
      WidgetsBinding.instance.platformDispatcher.locale.toString();

  static List<Locale> _platformLocales() =>
      WidgetsBinding.instance.platformDispatcher.locales;

  final Settings _settings;
  final String Function() _systemLocale;
  final List<Locale> Function() _systemLocales;

  /// The app language chosen in Settings, such as `hu`, or null to follow
  /// the system. A language the app no longer has counts as null.
  String? get languageOverride {
    final language = _settings.language;
    final known = AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == language,
    );
    return known ? language : null;
  }

  /// The language the app would be shown in when following the system.
  Locale get systemLanguage => appLocale(_systemLocales());

  /// The language the app is shown in.
  Locale get language {
    final override = languageOverride;
    return override == null ? systemLanguage : Locale(override);
  }

  Future<void> setLanguageOverride(String? language) async {
    if (language == languageOverride) return;
    await _settings.setLanguage(language);
    notifyListeners();
  }

  Settings get settings => _settings;

  /// The locale chosen in Settings, or null for the system default.
  String? get localeOverride => _settings.locale;

  String get systemLocale => _systemLocale();

  /// The locale used to parse numbers and format totals.
  String get effectiveLocale => localeOverride ?? systemLocale;

  Future<void> setLocaleOverride(String? locale) async {
    if (locale == localeOverride) return;
    await _settings.setLocale(locale);
    notifyListeners();
  }

  Spacing get spacing => Spacing.fromName(_settings.spacing);

  Future<void> setSpacing(Spacing spacing) async {
    if (spacing == this.spacing) return;
    await _settings.setSpacing(spacing.name);
    notifyListeners();
  }

  FontSize get fontSize => FontSize.fromName(_settings.fontSize);

  Future<void> setFontSize(FontSize fontSize) async {
    if (fontSize == this.fontSize) return;
    await _settings.setFontSize(fontSize.name);
    notifyListeners();
  }

  ColorMode get colorMode => ColorMode.fromName(_settings.colorMode);

  Future<void> setColorMode(ColorMode colorMode) async {
    if (colorMode == this.colorMode) return;
    await _settings.setColorMode(colorMode.name);
    notifyListeners();
  }

  /// Only matters while following the system.
  void systemLocaleChanged() {
    if (localeOverride == null || languageOverride == null) notifyListeners();
  }
}

/// The locales `intl` has number symbols for, sorted by their readable
/// name in [language]. Locales that write digits other than 0–9 are left
/// out, because the number parser only reads ASCII digits (plan §2), and so
/// are old codes that duplicate a current one.
List<String> selectableLocales([String language = 'en']) {
  final locales = [
    for (final e in numberFormatSymbols.entries)
      if (e.value.ZERO_DIGIT == '0' && !deprecatedLocaleAliases.contains(e.key))
        e.key,
  ];
  final names = {
    for (final l in locales) l: localeSortKey(localeDisplayName(l, language)),
  };
  return locales..sort((a, b) => names[a]!.compareTo(names[b]!));
}
