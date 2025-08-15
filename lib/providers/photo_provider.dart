import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../models/photo.dart';

final photoProvider =
StateNotifierProvider<PhotoNotifier, List<Photo>>((ref) => PhotoNotifier());

class PhotoNotifier extends StateNotifier<List<Photo>> {
  PhotoNotifier() : super(Hive.box<Photo>('photos').values.toList());

  final _box = Hive.box<Photo>('photos');

  void addPhoto(Photo p) {
    _box.put(p.id, p);
    state = _box.values.toList();
  }

  /// フィルム解放時：該当フィルムの写真をアルバムに表示可へ
  void unlockAlbum(String filmId) {
    final all = _box.values.toList();
    for (final p in all.where((e) => e.filmId == filmId)) {
      final updated = p.copyWith(isDeveloped: true, isVisibleInAlbum: true);
      _box.put(updated.id, updated);
    }
    state = _box.values.toList();
  }

  List<Photo> visibleOnlyByFilm(String filmId) {
    return state.where((p) => p.filmId == filmId && p.isVisibleInAlbum).toList();
  }

  List<Photo> visibleAll() {
    return state.where((p) => p.isVisibleInAlbum).toList();
  }
}
