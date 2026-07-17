import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';

class GlowingPill extends StatefulWidget {
  final Widget child;
  const GlowingPill({super.key, required this.child});

  @override
  State<GlowingPill> createState() => _GlowingPillState();
}

class _GlowingPillState extends State<GlowingPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _glow;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _glow = Tween<double>(
      begin: 8,
      end: 22,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _glow,
      builder: (context, child) {
        return Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: ColorConstraints.primaryAccent,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: ColorConstraints.primaryAccent.withValues(
                  alpha: 0.3 + (_controller.value * 0.5),
                ),
                blurRadius: _glow.value,
                spreadRadius: _glow.value / 8,
              ),
            ],
          ),
          child: widget.child,
        );
      },
    );
  }
}
