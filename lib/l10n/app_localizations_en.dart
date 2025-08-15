// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tabCapture => 'Capture';

  @override
  String get tabFilm => 'Film';

  @override
  String get tabAlbum => 'Album';

  @override
  String get titleCapture => 'Camera';

  @override
  String get titleFilm => 'Film Storage';

  @override
  String get titleAlbum => 'Album';

  @override
  String get btnShutter => 'Shutter';

  @override
  String get btnExchangeFilm => 'Exchange Film';

  @override
  String get toastNoShots => 'No shots remaining. Please exchange the film.';

  @override
  String get toastSaved => 'Saved to film.';

  @override
  String get toastFilmNew => 'New film created.';

  @override
  String get toastDevelopStart => 'Developing started.';

  @override
  String get toastReduced => 'Shortened by watching ad.';

  @override
  String get emptyFilm => 'No films yet.';

  @override
  String get emptyAlbum => 'No photos available.';

  @override
  String get dlgDevelopTitle => 'Start Developing?';

  @override
  String get dlgDevelopMsg => 'Photos will be unlocked when development completes.';

  @override
  String get dlgReduceTitle => 'Shorten Development?';

  @override
  String get dlgReduceMsg => 'Shorten to 3 days (demo: 3s).';

  @override
  String get cancel => 'Cancel';

  @override
  String get start => 'Start';

  @override
  String get shorten => 'Shorten';
}
