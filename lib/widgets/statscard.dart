import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';

class Statscard extends StatelessWidget {
  final Widget child;
  final bool glow;
  final double height;
  // final double width;
  const Statscard({
    super.key,
    required this.child,
    this.glow = false,
    required this.height,
    // required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: height,
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: ColorConstraints.cards,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1.0,
          ),
        ),
        child: Stack(
          children: [
            if (glow)
              Positioned(
                right: -45,
                top: -45,
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        ColorConstraints.primaryAccent.withValues(alpha: 0.3),
                        ColorConstraints.primaryAccent.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
            child,
          ],
        ),
      ),
    );
  }
}
