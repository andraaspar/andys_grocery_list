import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hu.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hu'),
  ];

  /// The app's name, also the title bar's title when no file name is known.
  ///
  /// In en, this message translates to:
  /// **'Andy\'s Grocery List'**
  String get appName;

  /// No description provided for @welcomeIntro.
  ///
  /// In en, this message translates to:
  /// **'Your lists are kept in one Markdown file. Put it in a synced folder to share it between devices.'**
  String get welcomeIntro;

  /// No description provided for @openExistingFile.
  ///
  /// In en, this message translates to:
  /// **'Open existing file'**
  String get openExistingFile;

  /// No description provided for @createNewFile.
  ///
  /// In en, this message translates to:
  /// **'Create new file'**
  String get createNewFile;

  /// Suggested name of a newly created file, offered in the system's file picker. Keep the .md extension.
  ///
  /// In en, this message translates to:
  /// **'todo.md'**
  String get newFileName;

  /// No description provided for @errorAccessLost.
  ///
  /// In en, this message translates to:
  /// **'Access to the file was lost. Please open it again.'**
  String get errorAccessLost;

  /// No description provided for @errorCannotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file.'**
  String get errorCannotOpen;

  /// No description provided for @errorCannotPick.
  ///
  /// In en, this message translates to:
  /// **'Could not pick a file.'**
  String get errorCannotPick;

  /// No description provided for @errorPickerBusy.
  ///
  /// In en, this message translates to:
  /// **'A file picker is already open.'**
  String get errorPickerBusy;

  /// Shown when reading or writing the file fails. The details come from the system and may be in English.
  ///
  /// In en, this message translates to:
  /// **'Could not access the file: {details}'**
  String errorFileAccess(String details);

  /// No description provided for @fileReloaded.
  ///
  /// In en, this message translates to:
  /// **'File changed externally — reloaded'**
  String get fileReloaded;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Tooltip of the ✓ button that ends editing or reorder mode.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @reorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get reorder;

  /// Title bar in reorder mode.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get dragToReorder;

  /// Title bar while the keyboard is open.
  ///
  /// In en, this message translates to:
  /// **'Editing'**
  String get editing;

  /// Title bar in selection mode.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(int count);

  /// No description provided for @switchFile.
  ///
  /// In en, this message translates to:
  /// **'Switch file'**
  String get switchFile;

  /// No description provided for @switchToEditMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to edit mode'**
  String get switchToEditMode;

  /// No description provided for @switchToViewMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to view mode'**
  String get switchToViewMode;

  /// No description provided for @moveList.
  ///
  /// In en, this message translates to:
  /// **'Move list'**
  String get moveList;

  /// No description provided for @moveItem.
  ///
  /// In en, this message translates to:
  /// **'Move item'**
  String get moveItem;

  /// No description provided for @listReset.
  ///
  /// In en, this message translates to:
  /// **'List reset'**
  String get listReset;

  /// No description provided for @listCopied.
  ///
  /// In en, this message translates to:
  /// **'List copied'**
  String get listCopied;

  /// No description provided for @noDoneItems.
  ///
  /// In en, this message translates to:
  /// **'No done items'**
  String get noDoneItems;

  /// No description provided for @listDeleted.
  ///
  /// In en, this message translates to:
  /// **'List deleted'**
  String get listDeleted;

  /// No description provided for @deletedNamedList.
  ///
  /// In en, this message translates to:
  /// **'Deleted \"{name}\"'**
  String deletedNamedList(String name);

  /// No description provided for @deletedItems.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count, plural, =1{1 item} other{{count} items}}'**
  String deletedItems(int count);

  /// A list's number of items, shown while dragging the list.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String itemCount(int count);

  /// No description provided for @copiedItems.
  ///
  /// In en, this message translates to:
  /// **'Copied {count, plural, =1{1 item} other{{count} items}}'**
  String copiedItems(int count);

  /// Greyed out in an empty item.
  ///
  /// In en, this message translates to:
  /// **'Something'**
  String get itemPlaceholder;

  /// No description provided for @stateNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get stateNew;

  /// No description provided for @stateDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get stateDone;

  /// An item that could not be done, such as a product that was sold out.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get stateFailed;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @deselect.
  ///
  /// In en, this message translates to:
  /// **'Deselect'**
  String get deselect;

  /// Tooltip of the + button, which counts an item up (Milk → 2x Milk).
  ///
  /// In en, this message translates to:
  /// **'Add one'**
  String get addOne;

  /// Greyed out in an unnamed list's name.
  ///
  /// In en, this message translates to:
  /// **'Your brand new list'**
  String get listPlaceholder;

  /// No description provided for @listActions.
  ///
  /// In en, this message translates to:
  /// **'List actions'**
  String get listActions;

  /// List menu: sets every item of the list back to new.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetList;

  /// No description provided for @copyList.
  ///
  /// In en, this message translates to:
  /// **'Copy list'**
  String get copyList;

  /// List menu: deletes the list's done items.
  ///
  /// In en, this message translates to:
  /// **'Delete done'**
  String get deleteDone;

  /// No description provided for @deleteList.
  ///
  /// In en, this message translates to:
  /// **'Delete list'**
  String get deleteList;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}'**
  String total(String total);

  /// Only asked for more than one item.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} selected items?'**
  String confirmDeleteItems(int count);

  /// No description provided for @confirmDeleteList.
  ///
  /// In en, this message translates to:
  /// **'Delete this list?'**
  String get confirmDeleteList;

  /// No description provided for @confirmDeleteListWithItems.
  ///
  /// In en, this message translates to:
  /// **'Delete this list and its {count, plural, =1{1 item} other{{count} items}}?'**
  String confirmDeleteListWithItems(int count);

  /// No description provided for @confirmDeleteNamedList.
  ///
  /// In en, this message translates to:
  /// **'Delete list \"{name}\"?'**
  String confirmDeleteNamedList(String name);

  /// No description provided for @confirmDeleteNamedListWithItems.
  ///
  /// In en, this message translates to:
  /// **'Delete list \"{name}\" and its {count, plural, =1{1 item} other{{count} items}}?'**
  String confirmDeleteNamedListWithItems(String name, int count);

  /// No description provided for @howToUse.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get howToUse;

  /// Followed by the item states in order: [box] new → [box] done → [box] failed.
  ///
  /// In en, this message translates to:
  /// **'Tap an item:'**
  String get helpTapItem;

  /// Followed by the item states in order: [box] new → [box] done → [box] failed.
  ///
  /// In en, this message translates to:
  /// **'Tap a box:'**
  String get helpTapBox;

  /// No description provided for @helpStateNew.
  ///
  /// In en, this message translates to:
  /// **'new'**
  String get helpStateNew;

  /// No description provided for @helpStateDone.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get helpStateDone;

  /// No description provided for @helpStateFailed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get helpStateFailed;

  /// No description provided for @helpLongPress.
  ///
  /// In en, this message translates to:
  /// **'Long-press an item to select it.'**
  String get helpLongPress;

  /// No description provided for @helpViewMode.
  ///
  /// In en, this message translates to:
  /// **'View mode keeps the lists safe from changes. Tap the lock at the bottom right to edit them again.'**
  String get helpViewMode;

  /// No description provided for @helpEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter adds an item. Enter on an empty item, or at the start of an item below an empty one, starts a new list.'**
  String get helpEnter;

  /// No description provided for @helpBackspace.
  ///
  /// In en, this message translates to:
  /// **'Backspace at the start of an item joins it to the one above, or the list to the list above. In an empty list name, it joins the list up, or removes it if it has no items.'**
  String get helpBackspace;

  /// Explains the + button. Keep the 2x prefix: it is what the app writes.
  ///
  /// In en, this message translates to:
  /// **'Counts up: Milk → 2x Milk.'**
  String get helpCountsUp;

  /// No description provided for @helpPrice.
  ///
  /// In en, this message translates to:
  /// **'End an item with a price, like Milk 1.29. Done items add up to the total.'**
  String get helpPrice;

  /// No description provided for @helpPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste several lines to add many items at once.'**
  String get helpPaste;

  /// No description provided for @helpReorder.
  ///
  /// In en, this message translates to:
  /// **'Tap ⇅ at the top to move items and lists: drag the ≡ handle, or long-press a row.'**
  String get helpReorder;

  /// No description provided for @helpLock.
  ///
  /// In en, this message translates to:
  /// **'The lock at the bottom right switches to view mode: tap anywhere on an item to change its state, and nothing gets edited or deleted by accident.'**
  String get helpLock;

  /// No description provided for @helpListMenu.
  ///
  /// In en, this message translates to:
  /// **'Next to a list name: reset, copy or delete the list.'**
  String get helpListMenu;

  /// No description provided for @recentFiles.
  ///
  /// In en, this message translates to:
  /// **'Recent files'**
  String get recentFiles;

  /// No description provided for @removeFromRecentFiles.
  ///
  /// In en, this message translates to:
  /// **'Remove from recent files'**
  String get removeFromRecentFiles;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @noFile.
  ///
  /// In en, this message translates to:
  /// **'No file'**
  String get noFile;

  /// No description provided for @changeFile.
  ///
  /// In en, this message translates to:
  /// **'Change file'**
  String get changeFile;

  /// No description provided for @numberFormat.
  ///
  /// In en, this message translates to:
  /// **'Number format'**
  String get numberFormat;

  /// No description provided for @spacing.
  ///
  /// In en, this message translates to:
  /// **'Spacing'**
  String get spacing;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @colors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get colors;

  /// No description provided for @sameAsPhone.
  ///
  /// In en, this message translates to:
  /// **'Same as phone'**
  String get sameAsPhone;

  /// The app language or number format that follows the phone's. The placeholder is a language, or a language and region.
  ///
  /// In en, this message translates to:
  /// **'Same as phone ({locale})'**
  String sameAsPhoneLocale(String locale);

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// This language's name in itself, offered in the Language setting: Magyar, Deutsch, …
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// No description provided for @searchLocales.
  ///
  /// In en, this message translates to:
  /// **'Search languages and countries'**
  String get searchLocales;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearSearch;

  /// No description provided for @spacingDense.
  ///
  /// In en, this message translates to:
  /// **'Dense'**
  String get spacingDense;

  /// No description provided for @spacingComfortable.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get spacingComfortable;

  /// No description provided for @spacingRoomy.
  ///
  /// In en, this message translates to:
  /// **'Roomy'**
  String get spacingRoomy;

  /// No description provided for @fontSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get fontSizeSmall;

  /// No description provided for @fontSizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get fontSizeNormal;

  /// No description provided for @fontSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get fontSizeLarge;

  /// No description provided for @fontSizeLarger.
  ///
  /// In en, this message translates to:
  /// **'Larger'**
  String get fontSizeLarger;

  /// No description provided for @colorsLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get colorsLight;

  /// No description provided for @colorsDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get colorsDark;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hu'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hu':
      return AppLocalizationsHu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
