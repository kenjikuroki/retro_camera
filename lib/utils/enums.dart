import 'package:hive/hive.dart';
part 'enums.g.dart';

@HiveType(typeId: 0)
enum FilmStatus {
  @HiveField(0)
  ready,        // 交換直後 27枚

  @HiveField(1)
  exposing,     // 撮影中（残枚数減少）

  @HiveField(2)
  developing,   // 現像カウント中

  @HiveField(3)
  completed,    // 封筒で解放待ち
}
