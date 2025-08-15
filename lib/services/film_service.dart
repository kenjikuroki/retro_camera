import 'package:retro_camera/models/film.dart';
import 'package:retro_camera/utils/enums.dart'; // FilmStatus を使うために追加

class FilmService {
  Future<void> updateFilmStatus(Film film, FilmStatus status) async {
    final updated = film.copyWith(status: status);
    await updated.save();
  }
}
