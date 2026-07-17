import 'package:flutter/material.dart';
import 'package:lectureforge/constants/Colors.dart';

class Secondarybutton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final double hPadding;
  final double vPadding;
  final Color bdcolor;
  final double borderRadius;
  final Color bcolor;
  const Secondarybutton({
    super.key,
    required this.child,
    required this.onPressed,
    required this.hPadding,
    required this.vPadding,
    required this.bdcolor,
    required this.borderRadius,
    required this.bcolor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bcolor,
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
