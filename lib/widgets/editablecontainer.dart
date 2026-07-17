import 'package:flutter/material.dart';

class Editablecontainer extends StatelessWidget {
  final Color bg;
  final int borderRadius;
  final Color borderColor;
  final double borderWidth;
  final Widget child;
  const Editablecontainer({
    super.key,
    required this.bg,
    required this.borderRadius,
    required this.borderColor,
    required this.borderWidth,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(borderRadius.toDouble()),
        border: Border.all(color: borderColor, width: borderWidth.toDouble()),
      ),
      child: child,
    );
  }
}
