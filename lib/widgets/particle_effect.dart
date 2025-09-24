import 'package:flutter/material.dart';

class ParticleEffect extends StatelessWidget {
  final List<Offset> positions;

  const ParticleEffect({required this.positions, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: positions
          .map(
            (pos) => Positioned(
              left: pos.dx,
              top: pos.dy,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 1.0, end: 0.0),
                duration: const Duration(seconds: 2),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.scale(
                      scale: value,
                      child: Icon(Icons.star, color: Colors.yellow, size: 30),
                    ),
                  );
                },
              ),
            ),
          )
          .toList(),
    );
  }
}
