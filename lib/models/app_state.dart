import 'package:hive/hive.dart';
part 'app_state.g.dart';

@HiveType(typeId: 3)
class AppState extends HiveObject {
  @HiveField(0)
  final String? activeFilmId;

  @HiveField(1)
  final DateTime? lastOpenedAt;

  @HiveField(2)
  final Map<String, dynamic>? settings;

  // ← const を外す
  AppState({
    this.activeFilmId,
    this.lastOpenedAt,
    this.settings,
  });

  AppState copyWith({
    String? activeFilmId,
    DateTime? lastOpenedAt,
    Map<String, dynamic>? settings,
  }) {
    return AppState(
      activeFilmId: activeFilmId ?? this.activeFilmId,
      lastOpenedAt: lastOpenedAt ?? this.lastOpenedAt,
      settings: settings ?? this.settings,
    );
  }
}
