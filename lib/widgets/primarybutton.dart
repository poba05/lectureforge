import 'package:flutter/material.dart';
import 'package:lectureforge/constants/Colors.dart';

class Primarybutton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final double hPadding;
  final double vPadding;
  const Primarybutton({
    super.key,
    required this.child,
    required this.onPressed,
    required this.hPadding,
    required this.vPadding,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorConstraints.primaryAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding),
        elevation: 24,
        shadowColor: ColorConstraints.primaryAccent.withAlpha(255),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
