import 'package:flutter/material.dart';

class DotWidget extends StatelessWidget {
  final Offset position;
  final Animation<double> scale;
  final VoidCallback onTap;
  final double size;

  const DotWidget({
    required this.position,
    required this.scale,
    required this.onTap,
    required this.size,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: ScaleTransition(
        scale: scale,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
