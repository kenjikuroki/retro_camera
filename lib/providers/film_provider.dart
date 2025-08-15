import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/film.dart';
import '../utils/enums.dart';
import '../utils/constants.dart';

final filmProvider =
StateNotifierProvider<FilmNotifier, List<Film>>((ref) => FilmNotifier());

class FilmNotifier extends StateNotifier<List<Film>> {
  FilmNotifier() : super(Hive.box<Film>('films').values.toList());

  final _box = Hive.box<Film>('films');
  final _uuid = const Uuid();
  final Map<String, Timer> _devTimers = {};

  /// アクティブフィルム（簡易に最後を使用）
  Film? get activeFilm => state.isEmpty ? null : state.last;

  /// フィルム交換：常に27枚の新フィルムを作成して末尾に追加
  Film createNewFilm() {
    final film = Film(
      id: _uuid.v4(),
      createdAt: DateTime.now(),
      remainingShots: 27,
      status: FilmStatus.ready,
    );
    _box.put(film.id, film);
    state = _box.values.toList();
    return film;
  }

  /// 撮影 → 残枚数-1（0でも exposing のまま。現像開始はユーザー操作）
  void decrementShot(String filmId) {
    final film = _box.get(filmId);
    if (film == null) return;
    if (film.remainingShots <= 0) return;

    final newRemaining = film.remainingShots - 1;
    final updated = film.copyWith(
      remainingShots: newRemaining,
      status: FilmStatus.exposing,
    );
    _box.put(filmId, updated);
    state = _box.values.toList();
  }

  /// 現像開始（デモ：5秒、短縮3秒）
  void startDeveloping(String filmId) {
    final film = _box.get(filmId);
    if (film == null) return;
    final now = DateTime.now();
    final updated = film.copyWith(
      status: FilmStatus.developing,
      developStartAt: now,
      developEndAt: now.add(AppDurations.devDuration),
    );
    _box.put(filmId, updated);
    state = _box.values.toList();

    _devTimers[filmId]?.cancel();
    _devTimers[filmId] =
        Timer(AppDurations.devDuration, () => completeIfReady(filmId));
  }

  /// 広告視聴で短縮（デモ：3秒）
  void reduceByAds(String filmId) {
    final film = _box.get(filmId);
    if (film == null || film.reducedByAds) return;
    if (film.status != FilmStatus.developing) return;

    final base = film.developStartAt ?? DateTime.now();
    final newEnd = base.add(AppDurations.devReduced);
    final updated = film.copyWith(developEndAt: newEnd, reducedByAds: true);
    _box.put(filmId, updated);
    state = _box.values.toList();

    _devTimers[filmId]?.cancel();
    final wait = newEnd.difference(DateTime.now());
    _devTimers[filmId] =
        Timer(wait.isNegative ? Duration.zero : wait, () => completeIfReady(filmId));
  }

  /// developEndAt 到達なら completed に遷移
  void completeIfReady(String filmId) {
    final film = _box.get(filmId);
    if (film == null) return;
    if (film.status != FilmStatus.developing) return;
    if (film.developEndAt == null) return;
    if (DateTime.now().isBefore(film.developEndAt!)) return;

    final updated = film.copyWith(status: FilmStatus.completed);
    _box.put(filmId, updated);
    state = _box.values.toList();
  }

  /// フィルムを削除（封筒解放後に自動削除に使用）
  void removeFilm(String filmId) {
    _devTimers[filmId]?.cancel();
    _devTimers.remove(filmId);
    _box.delete(filmId);
    state = _box.values.toList();
  }
}
