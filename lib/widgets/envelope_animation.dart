import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'photo_frame.dart';

/// 封筒から写真が出てくる最終版アニメ
class EnvelopeAnimation extends StatefulWidget {
  final VoidCallback onFinished;
  const EnvelopeAnimation({super.key, required this.onFinished});

  @override
  State<EnvelopeAnimation> createState() => _EnvelopeAnimationState();
}

class _EnvelopeAnimationState extends State<EnvelopeAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _slide;
  late final Animation<double> _tilt;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: AppDurations.envelopeAnim);
    _slide = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    _tilt = CurvedAnimation(parent: _c, curve: const Interval(0.2, 1.0, curve: Curves.easeOut));
    _opacity = CurvedAnimation(parent: _c, curve: const Interval(0.0, 0.3, curve: Curves.easeIn));

    _c.forward().whenComplete(widget.onFinished);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 机の上の雰囲気
    return Stack(
      alignment: Alignment.center,
      children: [
        // 背景
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.brown.shade200, Colors.brown.shade100],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // 封筒（口部分に濃い影）
        Positioned(
          bottom: 100,
          child: AnimatedBuilder(
            animation: _opacity,
            builder: (_, __) {
              return Opacity(
                opacity: _opacity.value,
                child: _envelope(),
              );
            },
          ),
        ),
        // 写真（斜めに傾きながら封筒からスライドアップ）
        AnimatedBuilder(
          animation: _c,
          builder: (_, __) {
            final dy = lerpDouble(140, -10, _slide.value);
            final angle = lerpDouble(-8, 0, _tilt.value)! * math.pi / 180;
            return Transform.translate(
              offset: Offset(0, dy!),
              child: Transform.rotate(
                angle: angle,
                child: const SizedBox(
                  width: 240,
                  height: 160,
                  child: PhotoFrame(
                    // 中身は透明（ここでは写真画像は省略・フレームだけで質感を出す）
                    child: SizedBox.expand(),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _envelope() {
    return Container(
      width: 260,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.brown.shade300,
        borderRadius: BorderRadius.circular(4),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 6))],
      ),
      child: Stack(
        children: [
          // 内側の濃い影
          Positioned.fill(
            child: Container(
              margin: const EdgeInsets.only(top: 60),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black26, Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          // 封筒のフラップ
          Align(
            alignment: Alignment.topCenter,
            child: Transform.translate(
              offset: const Offset(0, -2),
              child: Container(
                width: 260,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.brown.shade200,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 補助
double? lerpDouble(num a, num b, double t) => a + (b - a) * t;
