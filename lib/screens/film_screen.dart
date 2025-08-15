import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/film_provider.dart';
import '../providers/photo_provider.dart';
import '../utils/enums.dart';
import '../widgets/film_card.dart';
import 'envelope_animation_screen.dart';
import 'main_screen.dart';

class FilmScreen extends ConsumerWidget {
  const FilmScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final films = ref.watch(filmProvider);

    return Scaffold(
      appBar: AppBar(title: Text(loc.titleFilm)),
      body: films.isEmpty
          ? Center(child: Text(loc.emptyFilm))
          : ListView.builder(
        itemCount: films.length,
        itemBuilder: (c, i) {
          final f = films[i];
          return FilmCard(
            film: f,
            onTap: () {
              if (f.status == FilmStatus.ready || f.status == FilmStatus.exposing) {
                _confirmStartDevelop(context, ref, f.id);
              } else if (f.status == FilmStatus.developing) {
                _confirmReduce(context, ref, f.id);
              } else if (f.status == FilmStatus.completed) {
                // 封筒アニメ → 写真解放 → ★自動でフィルム削除 → アルバムへ
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => EnvelopeAnimationScreen(
                      onCompleted: () {
                        ref.read(photoProvider.notifier).unlockAlbum(f.id);
                        ref.read(filmProvider.notifier).removeFilm(f.id); // ★自動削除
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => const MainScreen(initialIndex: 2),
                          ),
                              (route) => false,
                        );
                      },
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
      // 交換ボタンはメイン画面に移動済み（ここには置かない）
    );
  }

  void _confirmStartDevelop(BuildContext context, WidgetRef ref, String filmId) async {
    final loc = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(loc.dlgDevelopTitle),
        content: Text(loc.dlgDevelopMsg),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(loc.cancel)),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text(loc.start)),
        ],
      ),
    );
    if (ok == true) {
      ref.read(filmProvider.notifier).startDeveloping(filmId);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(loc.toastDevelopStart)));
    }
  }

  void _confirmReduce(BuildContext context, WidgetRef ref, String filmId) async {
    final loc = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(loc.dlgReduceTitle),
        content: Text(loc.dlgReduceMsg),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(loc.cancel)),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text(loc.shorten)),
        ],
      ),
    );
    if (ok == true) {
      ref.read(filmProvider.notifier).reduceByAds(filmId);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(loc.toastReduced)));
    }
  }
}
