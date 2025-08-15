import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../models/app_state.dart';

final appStateProvider =
StateNotifierProvider<AppStateNotifier, AppState?>((ref) => AppStateNotifier());

class AppStateNotifier extends StateNotifier<AppState?> {
  AppStateNotifier() : super(Hive.box<AppState>('appState').get('singleton')) {
    _box = Hive.box<AppState>('appState');
    // ← const を外したので、ここも非constに
    state ??= AppState();
  }

  late final Box<AppState> _box;

  void setActiveFilm(String filmId) {
    final next = (state ?? AppState()).copyWith(
      activeFilmId: filmId,
      lastOpenedAt: DateTime.now(),
    );
    _box.put('singleton', next);
    state = next;
  }
}
