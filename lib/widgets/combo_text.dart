import 'package:flutter/material.dart';

class ComboText extends StatelessWidget {
  final int comboCount;

  const ComboText({required this.comboCount, super.key});

  @override
  Widget build(BuildContext context) {
    final text = comboCount > 20
        ? 'WOW!! You have x$comboCount Combo?!'
        : comboCount > 10
        ? 'SUPER COMBO: x$comboCount'
        : 'Combo: x$comboCount';

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: 1.2),
      duration: const Duration(milliseconds: 300),
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, color: Colors.orange),
          ),
        );
      },
    );
  }
}
