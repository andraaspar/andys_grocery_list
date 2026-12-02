// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appName => 'Andris Bevlistája';

  @override
  String get welcomeIntro =>
      'A listáid egyetlen Markdown-fájlban vannak. Ha egy szinkronizált mappába teszed, több eszközön is elérheted őket.';

  @override
  String get openExistingFile => 'Meglévő fájl megnyitása';

  @override
  String get createNewFile => 'Új fájl létrehozása';

  @override
  String get newFileName => 'bevásárlólista.md';

  @override
  String get errorAccessLost =>
      'Megszűnt a hozzáférés a fájlhoz. Kérlek, nyisd meg újra.';

  @override
  String get errorCannotOpen => 'Nem sikerült megnyitni a fájlt.';

  @override
  String get errorCannotPick => 'Nem sikerült fájlt választani.';

  @override
  String get errorPickerBusy => 'Már nyitva van egy fájlválasztó.';

  @override
  String errorFileAccess(String details) {
    return 'Nem sikerült hozzáférni a fájlhoz: $details';
  }

  @override
  String get fileReloaded => 'A fájl máshol módosult – újratöltve';

  @override
  String get undo => 'Visszavonás';

  @override
  String get cancel => 'Mégse';

  @override
  String get delete => 'Törlés';

  @override
  String get copy => 'Másolás';

  @override
  String get close => 'Bezárás';

  @override
  String get done => 'Kész';

  @override
  String get settings => 'Beállítások';

  @override
  String get reorder => 'Átrendezés';

  @override
  String get dragToReorder => 'Húzással rendezd át';

  @override
  String get editing => 'Szerkesztés';

  @override
  String selectedCount(int count) {
    return '$count kijelölve';
  }

  @override
  String get switchFile => 'Másik fájl';

  @override
  String get switchToEditMode => 'Váltás szerkesztő módba';

  @override
  String get switchToViewMode => 'Váltás megtekintő módba';

  @override
  String get moveList => 'Lista áthelyezése';

  @override
  String get moveItem => 'Tétel áthelyezése';

  @override
  String get listReset => 'Lista visszaállítva';

  @override
  String get listCopied => 'Lista másolva';

  @override
  String get noDoneItems => 'Nincs kész tétel';

  @override
  String get listDeleted => 'Lista törölve';

  @override
  String deletedNamedList(String name) {
    return '„$name” törölve';
  }

  @override
  String deletedItems(int count) {
    return '$count tétel törölve';
  }

  @override
  String itemCount(int count) {
    return '$count tétel';
  }

  @override
  String copiedItems(int count) {
    return '$count tétel másolva';
  }

  @override
  String get itemPlaceholder => 'Valami';

  @override
  String get stateNew => 'Új';

  @override
  String get stateDone => 'Kész';

  @override
  String get stateFailed => 'Nem sikerült';

  @override
  String get select => 'Kijelölés';

  @override
  String get deselect => 'Kijelölés megszüntetése';

  @override
  String get addOne => 'Eggyel több';

  @override
  String get listPlaceholder => 'Vadonatúj listád';

  @override
  String get listActions => 'Listaműveletek';

  @override
  String get resetList => 'Visszaállítás';

  @override
  String get copyList => 'Lista másolása';

  @override
  String get deleteDone => 'Készek törlése';

  @override
  String get deleteList => 'Lista törlése';

  @override
  String total(String total) {
    return 'Összesen: $total';
  }

  @override
  String confirmDeleteItems(int count) {
    return 'Törlöd a kijelölt $count tételt?';
  }

  @override
  String get confirmDeleteList => 'Törlöd ezt a listát?';

  @override
  String confirmDeleteListWithItems(int count) {
    return 'Törlöd ezt a listát a benne lévő $count tétellel együtt?';
  }

  @override
  String confirmDeleteNamedList(String name) {
    return 'Törlöd ezt a listát: „$name”?';
  }

  @override
  String confirmDeleteNamedListWithItems(String name, int count) {
    return 'Törlöd ezt a listát: „$name”, a benne lévő $count tétellel együtt?';
  }

  @override
  String get howToUse => 'Használat';

  @override
  String get helpTapItem => 'Koppints egy tételre:';

  @override
  String get helpTapBox => 'Koppints egy négyzetre:';

  @override
  String get helpStateNew => 'új';

  @override
  String get helpStateDone => 'kész';

  @override
  String get helpStateFailed => 'nem sikerült';

  @override
  String get helpLongPress => 'Egy tételt hosszan nyomva kijelölhetsz.';

  @override
  String get helpViewMode =>
      'Megtekintő módban a listák nem változhatnak meg. A szerkesztéshez koppints a jobb alsó sarokban lévő lakatra.';

  @override
  String get helpEnter =>
      'Az Enter új tételt ad hozzá. Üres tételen, vagy egy üres tétel alatti tétel elején új listát kezd.';

  @override
  String get helpBackspace =>
      'Tétel elején a Backspace a fölötte lévőhöz fűzi a tételt, lista elején pedig a fölötte lévő listához a listát. Üres listanévben a listát a fölötte lévőhöz fűzi, vagy törli, ha nincs benne tétel.';

  @override
  String get helpCountsUp => 'Darabszám növelése: Tej → 2x Tej.';

  @override
  String get helpPrice =>
      'Írj árat a tétel végére, például: Tej 489. A kész tételek ára összeadódik.';

  @override
  String get helpPaste =>
      'Több sort beillesztve egyszerre sok tételt adhatsz hozzá.';

  @override
  String get helpReorder =>
      'Tételek és listák áthelyezéséhez koppints fent a ⇅ gombra, majd húzd a ≡ fogantyút, vagy nyomj hosszan egy sorra.';

  @override
  String get helpLock =>
      'A jobb alsó sarokban lévő lakattal megtekintő módba válthatsz: ilyenkor egy tételen bárhová koppintva válthatod az állapotát, és semmi sem módosul vagy törlődik véletlenül.';

  @override
  String get helpListMenu =>
      'A listanév mellett: a lista visszaállítása, másolása vagy törlése.';

  @override
  String get recentFiles => 'Legutóbbi fájlok';

  @override
  String get removeFromRecentFiles => 'Eltávolítás a legutóbbi fájlok közül';

  @override
  String get file => 'Fájl';

  @override
  String get noFile => 'Nincs fájl';

  @override
  String get changeFile => 'Másik fájl';

  @override
  String get numberFormat => 'Számformátum';

  @override
  String get spacing => 'Térköz';

  @override
  String get textSize => 'Betűméret';

  @override
  String get colors => 'Színek';

  @override
  String get sameAsPhone => 'Mint a telefonon';

  @override
  String sameAsPhoneLocale(String locale) {
    return 'Mint a telefonon ($locale)';
  }

  @override
  String get language => 'Nyelv';

  @override
  String get languageName => 'Magyar';

  @override
  String get searchLocales => 'Nyelvek és országok keresése';

  @override
  String get clearSearch => 'Keresés törlése';

  @override
  String get spacingDense => 'Sűrű';

  @override
  String get spacingComfortable => 'Kényelmes';

  @override
  String get spacingRoomy => 'Tágas';

  @override
  String get fontSizeSmall => 'Kicsi';

  @override
  String get fontSizeNormal => 'Normál';

  @override
  String get fontSizeLarge => 'Nagy';

  @override
  String get fontSizeLarger => 'Nagyobb';

  @override
  String get colorsLight => 'Világos';

  @override
  String get colorsDark => 'Sötét';
}
