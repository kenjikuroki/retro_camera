import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'l10n/app_localizations.dart';
import 'models/film.dart';
import 'models/photo.dart';
import 'models/app_state.dart';
import 'utils/enums.dart';
import 'screens/main_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(FilmStatusAdapter()); // enums.dart
  Hive.registerAdapter(FilmAdapter());
  Hive.registerAdapter(PhotoAdapter());
  Hive.registerAdapter(AppStateAdapter());

  await Hive.openBox<Film>('films');
  await Hive.openBox<Photo>('photos');
  await Hive.openBox<AppState>('appState');

  runApp(const ProviderScope(child: RetroCameraApp()));
}

class RetroCameraApp extends StatelessWidget {
  const RetroCameraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Retro Camera',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      // l10n: 端末地域に合わせ自動切替
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ja')],
      localeListResolutionCallback: (locales, supported) {
        if (locales != null) {
          for (final l in locales) {
            for (final s in supported) {
              if (l.languageCode == s.languageCode) return s;
            }
          }
        }
        return const Locale('en');
      },
      home: const MainScreen(initialIndex: 0),
    );
  }
}
