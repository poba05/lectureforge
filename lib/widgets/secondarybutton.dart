import 'package:flutter/material.dart';
import 'package:lectureforge/constants/Colors.dart';

class Secondarybutton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final double hPadding;
  final double vPadding;
  final Color bdcolor;
  final double borderRadius;
  const Secondarybutton({
    super.key,
    required this.child,
    required this.onPressed,
    required this.hPadding,
    required this.vPadding,
    required this.bdcolor,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorConstraints.background,
        side: BorderSide(color: bdcolor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
