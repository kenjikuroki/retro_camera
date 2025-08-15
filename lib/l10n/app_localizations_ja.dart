// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get tabCapture => 'メイン';

  @override
  String get tabFilm => 'フィルム';

  @override
  String get tabAlbum => 'アルバム';

  @override
  String get titleCapture => 'カメラ';

  @override
  String get titleFilm => 'フィルム格納';

  @override
  String get titleAlbum => 'アルバム';

  @override
  String get btnShutter => 'シャッター';

  @override
  String get btnExchangeFilm => 'フィルム交換';

  @override
  String get toastNoShots => '残枚数がありません。フィルム交換してください。';

  @override
  String get toastSaved => 'フィルムに保存しました。';

  @override
  String get toastFilmNew => '新しいフィルムを作成しました。';

  @override
  String get toastDevelopStart => '現像を開始しました。';

  @override
  String get toastReduced => '広告視聴で短縮しました。（デモ）';

  @override
  String get emptyFilm => 'フィルムがありません。';

  @override
  String get emptyAlbum => '表示できる写真がありません。';

  @override
  String get dlgDevelopTitle => '現像を開始しますか？';

  @override
  String get dlgDevelopMsg => '現像完了後に写真が解放されます。';

  @override
  String get dlgReduceTitle => '現像を短縮しますか？';

  @override
  String get dlgReduceMsg => '3日に短縮します。（デモでは3秒）';

  @override
  String get cancel => 'キャンセル';

  @override
  String get start => '開始';

  @override
  String get shorten => '短縮';
}
