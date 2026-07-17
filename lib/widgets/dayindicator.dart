import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';

class Dayindicator extends StatelessWidget {
  final String label;
  final bool selected;
  const Dayindicator({super.key, required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          height: 8,
          width: selected ? 28 : 8,
          decoration: BoxDecoration(
            color: selected
                ? ColorConstraints.primaryAccent
                : ColorConstraints.primaryAccent.withValues(alpha: .5),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            color: selected
                ? ColorConstraints.primaryAccent
                : ColorConstraints.textSecondary,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 500)],
          ),
        ),
      ],
    );
  }
}
