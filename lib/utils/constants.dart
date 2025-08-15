import 'package:flutter/material.dart';

/// ★テスト用：現像5秒 / 広告短縮3秒
/// 本番に戻すときは 7日 / 3日に変更
class AppDurations {
  static const devDuration = Duration(seconds: 5); // ←本番は Duration(days: 7)
  static const devReduced = Duration(seconds: 3);  // ←本番は Duration(days: 3)
  static const envelopeAnim = Duration(milliseconds: 1200); // 1.2s
}

class AppColors {
  static const ivory = Color(0xFFF6F0E6); // やや黄味アイボリー
  static const dateOrange = Color(0xFFFF7A00);
}
