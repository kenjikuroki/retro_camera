import 'package:flutter/material.dart';
import '../widgets/envelope_animation.dart';

class EnvelopeAnimationScreen extends StatelessWidget {
  final VoidCallback onCompleted;
  const EnvelopeAnimationScreen({super.key, required this.onCompleted});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      body: Center(
        child: EnvelopeAnimation(
          onFinished: onCompleted,
        ),
      ),
    );
  }
}
