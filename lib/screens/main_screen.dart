import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import 'capture_screen.dart';
import 'film_screen.dart';
import 'album_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  final int initialIndex;
  const MainScreen({super.key, this.initialIndex = 0});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  late int _index;

  final _pages = const [
    CaptureScreen(),
    FilmScreen(),
    AlbumScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.camera_alt), label: loc.tabCapture),
          BottomNavigationBarItem(icon: const Icon(Icons.movie), label: loc.tabFilm),
          BottomNavigationBarItem(icon: const Icon(Icons.photo_album), label: loc.tabAlbum),
        ],
      ),
    );
  }
}
