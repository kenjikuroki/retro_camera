import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/photo_provider.dart';
import '../widgets/photo_frame.dart';

class AlbumScreen extends ConsumerWidget {
  const AlbumScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final photos = ref.watch(photoProvider).where((p) => p.isVisibleInAlbum).toList();

    return Scaffold(
      appBar: AppBar(title: Text(loc.titleAlbum)),
      body: photos.isEmpty
          ? Center(child: Text(loc.emptyAlbum))
          : GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: photos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemBuilder: (_, i) {
          final p = photos[i];
          return PhotoFrame(
            child: Image.file(File(p.filePathThumb), fit: BoxFit.cover),
          );
        },
      ),
    );
  }
}
