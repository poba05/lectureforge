import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CourseContainer extends StatelessWidget {
  final String title;
  final String course;
  final String timelength;
  final Color color;
  final int progress;
  const CourseContainer({
    super.key,
    required this.title,
    required this.course,
    required this.timelength,
    required this.color,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: Container(
        height: 170,
        width: 210,
        decoration: BoxDecoration(
          color: AppColors.darkBlue.withValues(alpha: .5),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: AppColors.muted.withValues(alpha: .2),
            width: .1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Container(height: 4, width: double.infinity, color: color),
            ),
            SizedBox(
              height: 160,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Text(
                          course.toUpperCase(),
                          style: TextStyle(
                            color: color,
                            fontSize: 12,
                            fontFamily: "Geist_mono",
                            fontVariations: const [FontVariation('wght', 700)],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 5),
                        Text(
                          title,
                          style: TextStyle(
                            color: AppColors.primaryText,
                            fontSize: 14,
                            fontFamily: "Geist",
                            fontVariations: const [FontVariation('wght', 700)],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              timelength,
                              style: TextStyle(
                                color: AppColors.muted.withValues(alpha: .5),
                                fontSize: 12,
                                fontFamily: "Geist",
                                fontVariations: const [
                                  FontVariation('wght', 700),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  LucideIcons.play,
                                  size: 15,
                                  color: AppColors.darkBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: progress / 100,
                          color: color,
                          backgroundColor: AppColors.muted.withValues(
                            alpha: .2,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
