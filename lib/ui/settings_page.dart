import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../model/amounts.dart';
import '../model/locale_names.dart';
import '../state/settings_controller.dart';
import 'display_options.dart';
import 'file_switcher.dart';
import 'theme.dart';

export 'file_switcher.dart' show fileDisplayName;

/// Settings (plan §7): change file, the locale used for numbers, the row
/// spacing and text size, and light or dark colours.
class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.settings,
    required this.fileUri,
    required this.files,
  });

  final SettingsController settings;

  /// The current file's URI.
  final String? fileUri;

  /// What the file switcher offers.
  final FileActions files;

  Future<void> _changeFile(BuildContext context) async {
    final changed = await showFileSwitcher(context, files);
    if (changed && context.mounted) Navigator.pop(context);
  }

  Future<void> _pickLocale(BuildContext context) async {
    final picked = await Navigator.push<_LocaleChoice>(
      context,
      MaterialPageRoute(
        builder: (_) => LocalePickerPage(
          current: settings.localeOverride,
          systemLocale: settings.systemLocale,
        ),
      ),
    );
    if (picked != null) await settings.setLocaleOverride(picked.locale);
  }

  Future<void> _pickLanguage(BuildContext context) async {
    final l10n = context.l10n;
    final picked = await _pickOption(
      context,
      title: l10n.language,
      options: [
        const _LocaleChoice(null),
        for (final l in AppLocalizations.supportedLocales)
          _LocaleChoice(l.languageCode),
      ],
      current: _LocaleChoice(settings.languageOverride),
      label: (c) => Text(
        c.locale == null
            ? systemLanguageLabel(l10n, settings.systemLanguage)
            : languageName(c.locale!),
      ),
    );
    if (picked != null) await settings.setLanguageOverride(picked.locale);
  }

  Future<void> _pickSpacing(BuildContext context) async {
    final picked = await _pickOption(
      context,
      title: context.l10n.spacing,
      options: Spacing.values,
      current: settings.spacing,
      label: (s) => Text(s.label(context.l10n)),
    );
    if (picked != null) await settings.setSpacing(picked);
  }

  Future<void> _pickFontSize(BuildContext context) async {
    final style = Theme.of(context).textTheme.bodyLarge!;
    final l10n = context.l10n;
    final picked = await _pickOption(
      context,
      title: l10n.textSize,
      options: FontSize.values,
      current: settings.fontSize,
      // Each shown at its own size, relative to the current one.
      label: (f) => Text(
        f.label(l10n),
        style: style.copyWith(
          fontSize: style.fontSize! * f.factor / settings.fontSize.factor,
        ),
      ),
    );
    if (picked != null) await settings.setFontSize(picked);
  }

  Future<void> _pickColorMode(BuildContext context) async {
    final picked = await _pickOption(
      context,
      title: context.l10n.colors,
      options: ColorMode.values,
      current: settings.colorMode,
      label: (c) => Text(c.label(context.l10n)),
    );
    if (picked != null) await settings.setColorMode(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = l10n.localeName;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      bottomNavigationBar: const NavigationBarBacking(),
      body: ListenableBuilder(
        listenable: settings,
        builder: (context, _) {
          final override = settings.localeOverride;
          return ListView(
            children: [
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: Text(l10n.file),
                subtitle: Text(
                  fileUri == null ? l10n.noFile : fileDisplayName(fileUri!),
                ),
                trailing: TextButton(
                  onPressed: () => _changeFile(context),
                  child: Text(l10n.changeFile),
                ),
                onTap: () => _changeFile(context),
              ),
              ListTile(
                leading: const Icon(Icons.translate),
                title: Text(l10n.language),
                subtitle: Text(
                  settings.languageOverride == null
                      ? systemLanguageLabel(l10n, settings.systemLanguage)
                      : languageName(settings.languageOverride!),
                ),
                onTap: () => _pickLanguage(context),
              ),
              ListTile(
                leading: const Icon(Icons.numbers),
                title: Text(l10n.numberFormat),
                subtitle: Text(
                  '${override == null ? systemDefaultLabel(l10n, settings.systemLocale) : localeDisplayName(override, language)}'
                  ' · ${sampleNumber(settings.effectiveLocale)}',
                ),
                onTap: () => _pickLocale(context),
              ),
              ListTile(
                leading: const Icon(Icons.format_line_spacing),
                title: Text(l10n.spacing),
                subtitle: Text(settings.spacing.label(l10n)),
                onTap: () => _pickSpacing(context),
              ),
              ListTile(
                leading: const Icon(Icons.format_size),
                title: Text(l10n.textSize),
                subtitle: Text(settings.fontSize.label(l10n)),
                onTap: () => _pickFontSize(context),
              ),
              ListTile(
                leading: const Icon(Icons.contrast),
                title: Text(l10n.colors),
                subtitle: Text(settings.colorMode.label(l10n)),
                onTap: () => _pickColorMode(context),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// A dialog listing [options], with [current] checked. Null if dismissed.
Future<T?> _pickOption<T>(
  BuildContext context, {
  required String title,
  required List<T> options,
  required T current,
  required Widget Function(T) label,
}) => showDialog<T>(
  context: context,
  builder: (context) => SimpleDialog(
    title: Text(title),
    children: [
      for (final option in options)
        ListTile(
          title: label(option),
          trailing: option == current ? const Icon(Icons.check) : null,
          selected: option == current,
          contentPadding: const EdgeInsets.symmetric(horizontal: 24),
          onTap: () => Navigator.pop(context, option),
        ),
    ],
  ),
);

/// A language's name in that language, such as `Magyar` for `hu`.
String languageName(String languageCode) =>
    appStrings(Locale(languageCode)).languageName;

/// "Same as phone (English)", in [l10n]'s language.
String systemLanguageLabel(AppLocalizations l10n, Locale systemLanguage) =>
    l10n.sameAsPhoneLocale(languageName(systemLanguage.languageCode));

String systemDefaultLabel(AppLocalizations l10n, String systemLocale) =>
    l10n.sameAsPhoneLocale(localeDisplayName(systemLocale, l10n.localeName));

/// A sample total in [locale], showing its separators.
String sampleNumber(String locale) =>
    formatTotal(ListTotal(Decimal.parse('1234.56'), 2), locale);

/// The result of the locale picker. A null [locale] means the system default.
class _LocaleChoice {
  const _LocaleChoice(this.locale);
  final String? locale;

  @override
  bool operator ==(Object other) =>
      other is _LocaleChoice && other.locale == locale;

  @override
  int get hashCode => locale.hashCode;
}

/// A searchable list of locales, with the system default first.
class LocalePickerPage extends StatefulWidget {
  const LocalePickerPage({
    super.key,
    required this.current,
    required this.systemLocale,
  });

  /// The chosen locale, or null for the system default.
  final String? current;
  final String systemLocale;

  @override
  State<LocalePickerPage> createState() => _LocalePickerPageState();
}

class _LocalePickerPageState extends State<LocalePickerPage> {
  /// The selectable locales, sorted for each language they're shown in.
  static final _sorted = <String, List<String>>{};
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  /// Matches the readable name, the English one, or the code (`de_CH`,
  /// `de-CH`).
  bool _matches(String name, [String? code]) {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty || name.toLowerCase().contains(q)) return true;
    if (code == null) return false;
    return localeDisplayName(code).toLowerCase().contains(q) ||
        code.toLowerCase().contains(q.replaceAll('-', '_'));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = l10n.localeName;
    final systemLabel = systemDefaultLabel(l10n, widget.systemLocale);
    final all = _sorted.putIfAbsent(
      language,
      () => selectableLocales(language),
    );
    final locales = all
        .where((l) => _matches(localeDisplayName(l, language), l))
        .toList();
    final showSystem = _matches(systemLabel);
    return Scaffold(
      bottomNavigationBar: const NavigationBarBacking(),
      appBar: AppBar(
        title: TextField(
          controller: _search,
          autofocus: false,
          decoration: InputDecoration(
            hintText: l10n.searchLocales,
            border: InputBorder.none,
          ),
          onChanged: (_) => setState(() {}),
        ),
        actions: [
          if (_search.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: l10n.clearSearch,
              onPressed: () => setState(_search.clear),
            ),
        ],
      ),
      body: ListView.builder(
        itemCount: locales.length + (showSystem ? 1 : 0),
        itemBuilder: (context, index) {
          if (showSystem && index == 0) {
            return _tile(
              title: systemLabel,
              sample: sampleNumber(widget.systemLocale),
              selected: widget.current == null,
              choice: const _LocaleChoice(null),
            );
          }
          final locale = locales[index - (showSystem ? 1 : 0)];
          return _tile(
            title: localeDisplayName(locale, language),
            sample: sampleNumber(locale),
            selected: widget.current == locale,
            choice: _LocaleChoice(locale),
          );
        },
      ),
    );
  }

  Widget _tile({
    required String title,
    required String sample,
    required bool selected,
    required _LocaleChoice choice,
  }) => ListTile(
    title: Text(title),
    subtitle: Text(sample),
    trailing: selected ? const Icon(Icons.check) : null,
    selected: selected,
    onTap: () => Navigator.pop(context, choice),
  );
}
