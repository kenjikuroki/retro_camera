import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja')
  ];

  /// No description provided for @tabCapture.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get tabCapture;

  /// No description provided for @tabFilm.
  ///
  /// In en, this message translates to:
  /// **'Film'**
  String get tabFilm;

  /// No description provided for @tabAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get tabAlbum;

  /// No description provided for @titleCapture.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get titleCapture;

  /// No description provided for @titleFilm.
  ///
  /// In en, this message translates to:
  /// **'Film Storage'**
  String get titleFilm;

  /// No description provided for @titleAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get titleAlbum;

  /// No description provided for @btnShutter.
  ///
  /// In en, this message translates to:
  /// **'Shutter'**
  String get btnShutter;

  /// No description provided for @btnExchangeFilm.
  ///
  /// In en, this message translates to:
  /// **'Exchange Film'**
  String get btnExchangeFilm;

  /// No description provided for @toastNoShots.
  ///
  /// In en, this message translates to:
  /// **'No shots remaining. Please exchange the film.'**
  String get toastNoShots;

  /// No description provided for @toastSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to film.'**
  String get toastSaved;

  /// No description provided for @toastFilmNew.
  ///
  /// In en, this message translates to:
  /// **'New film created.'**
  String get toastFilmNew;

  /// No description provided for @toastDevelopStart.
  ///
  /// In en, this message translates to:
  /// **'Developing started.'**
  String get toastDevelopStart;

  /// No description provided for @toastReduced.
  ///
  /// In en, this message translates to:
  /// **'Shortened by watching ad.'**
  String get toastReduced;

  /// No description provided for @emptyFilm.
  ///
  /// In en, this message translates to:
  /// **'No films yet.'**
  String get emptyFilm;

  /// No description provided for @emptyAlbum.
  ///
  /// In en, this message translates to:
  /// **'No photos available.'**
  String get emptyAlbum;

  /// No description provided for @dlgDevelopTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Developing?'**
  String get dlgDevelopTitle;

  /// No description provided for @dlgDevelopMsg.
  ///
  /// In en, this message translates to:
  /// **'Photos will be unlocked when development completes.'**
  String get dlgDevelopMsg;

  /// No description provided for @dlgReduceTitle.
  ///
  /// In en, this message translates to:
  /// **'Shorten Development?'**
  String get dlgReduceTitle;

  /// No description provided for @dlgReduceMsg.
  ///
  /// In en, this message translates to:
  /// **'Shorten to 3 days (demo: 3s).'**
  String get dlgReduceMsg;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @shorten.
  ///
  /// In en, this message translates to:
  /// **'Shorten'**
  String get shorten;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ja': return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
