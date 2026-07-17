import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/widgets/dayindicator.dart';

class Weekdayindicator extends StatelessWidget {
  final int selectedIndex;
  const Weekdayindicator({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    const days = ["M", "T", "W", "T", "F", "S", "S"];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: ColorConstraints.cards,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: ColorConstraints.textSecondary.withValues(alpha: .2),
          width: .5,
        ),
      ),
      child: Row(
        children: List.generate(
          days.length,
          (index) => Expanded(
            child: Dayindicator(
              label: days[index],
              selected: index == selectedIndex,
            ),
          ),
        ),
      ),
    );
  }
}
