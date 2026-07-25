import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';

class Animatedbg extends StatelessWidget {
  final Widget? child;
  const Animatedbg({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.primaryBG),
      child: Stack(
        children: [
          Positioned.fill(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: 90,
                sigmaY: 90,
                tileMode: TileMode.decal,
              ),
              child: Stack(
                children: [
                  _postionedGradient(
                    top: -130,
                    left: -110,
                    size: 300,
                    gradient: AppGradients.blueAmbientLight,
                  ),
                  _postionedGradient(
                    top: 740,
                    left: 150,
                    size: 240,
                    gradient: AppGradients.pinkAmbientGlow,
                  ),
                  _postionedGradient(
                    top: 270,
                    right: -110,
                    size: 240,
                    gradient: AppGradients.greenAmbientGlow,
                  ),
                ],
              ),
            ),
          ),
          // keep gradients visible by not covering them with an opaque surface
          if (child != null) child!,
        ],
      ),
    );
  }
}

Widget _postionedGradient({
  double? top,
  double? left,
  double? right,
  double? bottom,
  required double size,
  required Gradient gradient,
}) {
  return Positioned(
    top: top,
    left: left,
    right: right,
    bottom: bottom,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(gradient: gradient, shape: BoxShape.circle),
    ),
  );
}
