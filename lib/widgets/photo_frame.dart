import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// 写ルンです風：均等白フチ（やや黄味）+ 角直角
/// 今回の最終決定：横長＆日付なし（アルバムでも常時フレーム）
class PhotoFrame extends StatelessWidget {
  final Widget child;
  const PhotoFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.ivory,
      padding: const EdgeInsets.all(6), // フチ厚3〜4%相当
      child: ClipRect(child: child),
    );
  }
}
