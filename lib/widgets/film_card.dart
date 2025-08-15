import 'package:flutter/material.dart';
import '../models/film.dart';
import '../utils/enums.dart';

class FilmCard extends StatelessWidget {
  final Film film;
  final VoidCallback onTap;
  const FilmCard({super.key, required this.film, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final statusText = switch (film.status) {
      FilmStatus.ready => 'ready',
      FilmStatus.exposing => 'exposing',
      FilmStatus.developing => 'developing',
      FilmStatus.completed => 'completed',
    };
    final trailing = switch (film.status) {
      FilmStatus.ready || FilmStatus.exposing => const Icon(Icons.play_circle_outline),
      FilmStatus.developing => const Icon(Icons.timelapse),
      FilmStatus.completed => const Icon(Icons.mail_outlined),
    };

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        onTap: onTap,
        title: Text('Film ${film.createdAt.toLocal()}'.split('.').first),
        subtitle: Text('Shots: ${film.remainingShots}  /  $statusText'),
        trailing: trailing,
      ),
    );
  }
}
