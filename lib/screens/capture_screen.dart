import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/film_provider.dart';
import '../providers/photo_provider.dart';
import '../models/photo.dart';
import '../utils/enums.dart';

class CaptureScreen extends ConsumerStatefulWidget {
  const CaptureScreen({super.key});

  @override
  ConsumerState<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends ConsumerState<CaptureScreen> {
  CameraController? _controller;
  bool _initializing = true;
  bool _flashOn = false;
  bool _isCapturing = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  /// カメラ初期化（背面・Medium解像度・YUV420で安定優先）
  Future<void> _initCamera() async {
    // 実行時権限
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      setState(() => _initializing = false);
      return;
    }

    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      setState(() => _initializing = false);
      return;
    }

    // 背面優先
    final back = cameras.firstWhere(
          (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );

    final controller = CameraController(
      back,
      ResolutionPreset.medium,              // highだと端末により不安定なため
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.yuv420, // プレビュー安定
    );

    await controller.initialize();
    await controller.setFlashMode(FlashMode.off);

    if (!mounted) return;
    setState(() {
      _controller = controller;
      _initializing = false;
    });
  }

  Future<void> _toggleFlash() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    _flashOn = !_flashOn;
    await c.setFlashMode(_flashOn ? FlashMode.always : FlashMode.off);
    if (mounted) setState(() {});
  }

  /// シャッターボタン → 即撮影
  Future<void> _shoot(BuildContext context) async {
    if (_isCapturing) return;
    final loc = AppLocalizations.of(context)!;

    final filmNotifier = ref.read(filmProvider.notifier);
    final film = filmNotifier.activeFilm ?? filmNotifier.createNewFilm();

    // 0枚 or 現像中は撮影不可
    if (film.remainingShots <= 0 || film.status == FilmStatus.developing) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(loc.toastNoShots)));
      return;
    }

    final c = _controller;
    if (c == null || !c.value.isInitialized) return;

    try {
      _isCapturing = true;

      // 撮影
      final xfile = await c.takePicture();

      // アプリ専用領域へ保存（本実装ではサムネ縮小推奨）
      final dir = await getApplicationDocumentsDirectory();
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      final fullPath = '${dir.path}/$id.jpg';
      final thumbPath = '${dir.path}/${id}_thumb.jpg';
      await File(xfile.path).copy(fullPath);
      await File(xfile.path).copy(thumbPath);

      // DB登録（現像前は非表示）
      ref.read(photoProvider.notifier).addPhoto(
        Photo(
          id: id,
          filePathThumb: thumbPath,
          filePathFull: fullPath,
          takenAt: DateTime.now(),
          filmId: film.id,
          isDeveloped: false,
          isVisibleInAlbum: false,
        ),
      );

      // 残枚数-1（exposingへ）
      filmNotifier.decrementShot(film.id);

      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(loc.toastSaved)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to capture: $e')),
      );
    } finally {
      _isCapturing = false;
    }
  }

  /// 歪み対策：プレビューサイズに合わせて“カバー表示”する箱
  Widget _cameraPreviewBox() {
    final c = _controller;
    if (c == null || !c.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    // previewSizeは横向き基準のため、縦UIではwidth/heightを入れ替えると自然にフィット
    final size = c.value.previewSize!;
    final previewW = size.height; // swap!
    final previewH = size.width;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: FittedBox(
        fit: BoxFit.cover, // 余白なしでカバー。引き伸ばし歪みを回避
        child: SizedBox(
          width: previewW,
          height: previewH,
          child: CameraPreview(c),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final films = ref.watch(filmProvider);
    final film = films.isNotEmpty ? films.last : null;
    final remaining = film?.remainingShots ?? 27;

    return Scaffold(
      appBar: AppBar(title: Text(loc.titleCapture)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 1段目：フィルム交換（左上）
              Row(
                children: [
                  SizedBox(
                    width: 180,
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ref.read(filmProvider.notifier).createNewFilm();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(loc.toastFilmNew)),
                        );
                      },
                      icon: const Icon(Icons.autorenew),
                      label: Text(loc.btnExchangeFilm),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 16),

              // 2段目：左フラッシュ、右プレビュー
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // フラッシュボタン（四角）
                    SizedBox(
                      width: 72,
                      height: 72,
                      child: Ink(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: _toggleFlash,
                          icon: Icon(_flashOn ? Icons.flash_on : Icons.flash_off),
                          tooltip: 'Flash',
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // ライブプレビュー（歪み対策済み）
                    Expanded(child: _cameraPreviewBox()),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // 3段目：残枚数 + シャッター（丸）
              Row(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$remaining',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('残り枚数', style: Theme.of(context).textTheme.bodyMedium),
                  const Spacer(),
                  SizedBox(
                    width: 84,
                    height: 84,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: (film == null ||
                          film.remainingShots <= 0 ||
                          _controller == null ||
                          !(_controller?.value.isInitialized ?? false))
                          ? null
                          : () => _shoot(context),
                      child: const Icon(Icons.camera, size: 36),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
