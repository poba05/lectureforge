import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';

class Heatmap extends StatelessWidget {
  final List<DateTime> sessions;
  const Heatmap({super.key, required this.sessions});

  int sessionCount(DateTime date) {
    return sessions
        .where(
          (session) =>
              session.year == date.year &&
              session.month == date.month &&
              session.day == date.day,
        )
        .length;
  }

  Color getColor(int count) {
    if (count == 0) {
      return AppColors.muted.withValues(alpha: .5);
    }

    if (count == 1) {
      return AppColors.blue.withValues(alpha: .3);
    }

    if (count == 2) {
      return AppColors.blue.withValues(alpha: .6);
    }

    if (count == 3) {
      return AppColors.blue.withValues(alpha: .9);
    }

    return AppColors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    final start = today.subtract(const Duration(days: 364));

    final List<List<DateTime>> weeks = [];

    List<DateTime> currentWeek = [];

    for (var i = 0; i < 365; i++) {
      final date = start.add(Duration(days: i));
      currentWeek.add(date);

      if (currentWeek.length == 7) {
        weeks.add(currentWeek);
        currentWeek = [];
      }
    }

    if (currentWeek.isNotEmpty) {
      weeks.add(currentWeek);
    }
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xff121722),
        borderRadius: BorderRadius.circular(24),
      ),

      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// MONTH LABELS
            Row(
              children: weeks.map((week) {
                final first = week.first;

                if (first.day <= 7) {
                  return SizedBox(
                    width: 20,
                    child: Text(
                      [
                        '',
                        'Jan',
                        'Feb',
                        'Mar',
                        'Apr',
                        'May',
                        'Jun',
                        'Jul',
                        'Aug',
                        'Sep',
                        'Oct',
                        'Nov',
                        'Dec',
                      ][first.month],
                      style: const TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 11,
                      ),
                    ),
                  );
                }

                return const SizedBox(width: 20);
              }).toList(),
            ),

            const SizedBox(height: 12),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: weeks.map((week) {
                return Padding(
                  padding: const EdgeInsets.only(right: 4),

                  child: Column(
                    children: week.map((day) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),

                        child: Container(
                          width: 16,

                          height: 16,

                          decoration: BoxDecoration(
                            color: getColor(sessionCount(day)),

                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
