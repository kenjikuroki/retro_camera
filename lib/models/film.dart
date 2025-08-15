import 'package:hive/hive.dart';
import '../utils/enums.dart';

part 'film.g.dart';

@HiveType(typeId: 1)
class Film extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime createdAt;

  @HiveField(2)
  final int remainingShots;

  @HiveField(3)
  final FilmStatus status;

  @HiveField(4)
  final DateTime? developStartAt;

  @HiveField(5)
  final DateTime? developEndAt;

  @HiveField(6)
  final bool reducedByAds;

  // ← const を外す
  Film({
    required this.id,
    required this.createdAt,
    this.remainingShots = 27,
    this.status = FilmStatus.ready,
    this.developStartAt,
    this.developEndAt,
    this.reducedByAds = false,
  });

  Film copyWith({
    String? id,
    DateTime? createdAt,
    int? remainingShots,
    FilmStatus? status,
    DateTime? developStartAt,
    DateTime? developEndAt,
    bool? reducedByAds,
  }) {
    return Film(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      remainingShots: remainingShots ?? this.remainingShots,
      status: status ?? this.status,
      developStartAt: developStartAt ?? this.developStartAt,
      developEndAt: developEndAt ?? this.developEndAt,
      reducedByAds: reducedByAds ?? this.reducedByAds,
    );
  }
}
