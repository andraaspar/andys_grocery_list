// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Andy\'s Grocery List';

  @override
  String get welcomeIntro =>
      'Your lists are kept in one Markdown file. Put it in a synced folder to share it between devices.';

  @override
  String get openExistingFile => 'Open existing file';

  @override
  String get createNewFile => 'Create new file';

  @override
  String get newFileName => 'todo.md';

  @override
  String get errorAccessLost =>
      'Access to the file was lost. Please open it again.';

  @override
  String get errorCannotOpen => 'Could not open the file.';

  @override
  String get errorCannotPick => 'Could not pick a file.';

  @override
  String get errorPickerBusy => 'A file picker is already open.';

  @override
  String errorFileAccess(String details) {
    return 'Could not access the file: $details';
  }

  @override
  String get fileReloaded => 'File changed externally — reloaded';

  @override
  String get undo => 'Undo';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get copy => 'Copy';

  @override
  String get close => 'Close';

  @override
  String get done => 'Done';

  @override
  String get settings => 'Settings';

  @override
  String get reorder => 'Reorder';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get editing => 'Editing';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get switchFile => 'Switch file';

  @override
  String get switchToEditMode => 'Switch to edit mode';

  @override
  String get switchToViewMode => 'Switch to view mode';

  @override
  String get moveList => 'Move list';

  @override
  String get moveItem => 'Move item';

  @override
  String get listReset => 'List reset';

  @override
  String get listCopied => 'List copied';

  @override
  String get noDoneItems => 'No done items';

  @override
  String get listDeleted => 'List deleted';

  @override
  String deletedNamedList(String name) {
    return 'Deleted \"$name\"';
  }

  @override
  String deletedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'Deleted $_temp0';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String copiedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'Copied $_temp0';
  }

  @override
  String get itemPlaceholder => 'Something';

  @override
  String get stateNew => 'New';

  @override
  String get stateDone => 'Done';

  @override
  String get stateFailed => 'Failed';

  @override
  String get select => 'Select';

  @override
  String get deselect => 'Deselect';

  @override
  String get addOne => 'Add one';

  @override
  String get listPlaceholder => 'Your brand new list';

  @override
  String get listActions => 'List actions';

  @override
  String get resetList => 'Reset';

  @override
  String get copyList => 'Copy list';

  @override
  String get deleteDone => 'Delete done';

  @override
  String get deleteList => 'Delete list';

  @override
  String total(String total) {
    return 'Total: $total';
  }

  @override
  String confirmDeleteItems(int count) {
    return 'Delete $count selected items?';
  }

  @override
  String get confirmDeleteList => 'Delete this list?';

  @override
  String confirmDeleteListWithItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'Delete this list and its $_temp0?';
  }

  @override
  String confirmDeleteNamedList(String name) {
    return 'Delete list \"$name\"?';
  }

  @override
  String confirmDeleteNamedListWithItems(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'Delete list \"$name\" and its $_temp0?';
  }

  @override
  String get howToUse => 'How to use';

  @override
  String get helpTapItem => 'Tap an item:';

  @override
  String get helpTapBox => 'Tap a box:';

  @override
  String get helpStateNew => 'new';

  @override
  String get helpStateDone => 'done';

  @override
  String get helpStateFailed => 'failed';

  @override
  String get helpLongPress => 'Long-press an item to select it.';

  @override
  String get helpViewMode =>
      'View mode keeps the lists safe from changes. Tap the lock at the bottom right to edit them again.';

  @override
  String get helpEnter =>
      'Enter adds an item. Enter on an empty item, or at the start of an item below an empty one, starts a new list.';

  @override
  String get helpBackspace =>
      'Backspace at the start of an item joins it to the one above, or the list to the list above. In an empty list name, it joins the list up, or removes it if it has no items.';

  @override
  String get helpCountsUp => 'Counts up: Milk → 2x Milk.';

  @override
  String get helpPrice =>
      'End an item with a price, like Milk 1.29. Done items add up to the total.';

  @override
  String get helpPaste => 'Paste several lines to add many items at once.';

  @override
  String get helpReorder =>
      'Tap ⇅ at the top to move items and lists: drag the ≡ handle, or long-press a row.';

  @override
  String get helpLock =>
      'The lock at the bottom right switches to view mode: tap anywhere on an item to change its state, and nothing gets edited or deleted by accident.';

  @override
  String get helpListMenu =>
      'Next to a list name: reset, copy or delete the list.';

  @override
  String get recentFiles => 'Recent files';

  @override
  String get removeFromRecentFiles => 'Remove from recent files';

  @override
  String get file => 'File';

  @override
  String get noFile => 'No file';

  @override
  String get changeFile => 'Change file';

  @override
  String get numberFormat => 'Number format';

  @override
  String get spacing => 'Spacing';

  @override
  String get textSize => 'Text size';

  @override
  String get colors => 'Colors';

  @override
  String get sameAsPhone => 'Same as phone';

  @override
  String sameAsPhoneLocale(String locale) {
    return 'Same as phone ($locale)';
  }

  @override
  String get language => 'Language';

  @override
  String get languageName => 'English';

  @override
  String get searchLocales => 'Search languages and countries';

  @override
  String get clearSearch => 'Clear';

  @override
  String get spacingDense => 'Dense';

  @override
  String get spacingComfortable => 'Comfortable';

  @override
  String get spacingRoomy => 'Roomy';

  @override
  String get fontSizeSmall => 'Small';

  @override
  String get fontSizeNormal => 'Normal';

  @override
  String get fontSizeLarge => 'Large';

  @override
  String get fontSizeLarger => 'Larger';

  @override
  String get colorsLight => 'Light';

  @override
  String get colorsDark => 'Dark';
}
