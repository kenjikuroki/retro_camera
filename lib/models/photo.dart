import 'package:hive/hive.dart';
part 'photo.g.dart';

@HiveType(typeId: 2)
class Photo extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String filePathThumb;

  @HiveField(2)
  final String filePathFull;

  @HiveField(3)
  final DateTime takenAt;

  @HiveField(4)
  final String filmId;

  @HiveField(5)
  final bool isDeveloped;

  @HiveField(6)
  final bool isVisibleInAlbum;

  // ← const を外す
  Photo({
    required this.id,
    required this.filePathThumb,
    required this.filePathFull,
    required this.takenAt,
    required this.filmId,
    this.isDeveloped = false,
    this.isVisibleInAlbum = false,
  });

  Photo copyWith({
    String? id,
    String? filePathThumb,
    String? filePathFull,
    DateTime? takenAt,
    String? filmId,
    bool? isDeveloped,
    bool? isVisibleInAlbum,
  }) {
    return Photo(
      id: id ?? this.id,
      filePathThumb: filePathThumb ?? this.filePathThumb,
      filePathFull: filePathFull ?? this.filePathFull,
      takenAt: takenAt ?? this.takenAt,
      filmId: filmId ?? this.filmId,
      isDeveloped: isDeveloped ?? this.isDeveloped,
      isVisibleInAlbum: isVisibleInAlbum ?? this.isVisibleInAlbum,
    );
  }
}
