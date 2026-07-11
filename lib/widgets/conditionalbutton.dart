import 'package:flutter/material.dart';

class Conditionalbutton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Color color;
  final double hpadding;
  final double vpadding;
  final bool enabled;
  const Conditionalbutton({
    super.key,
    required this.onPressed,
    required this.child,
    required this.color,
    required this.hpadding,
    required this.vpadding,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: enabled ? color : color.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.symmetric(horizontal: hpadding, vertical: vpadding),
        disabledBackgroundColor: color.withValues(alpha: 0.3),
      ),
      child: child,
    );
  }
}
