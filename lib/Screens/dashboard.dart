import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/constants/courses_data.dart';
import 'package:lectureforge/constants/dashboard_btns.dart';
import 'package:lectureforge/constants/heatmap_model.dart';
import 'package:lectureforge/widgets/animatedbg.dart';
import 'package:lectureforge/widgets/course_container.dart';
import 'package:lectureforge/widgets/heatmap.dart';
import 'package:lectureforge/widgets/navbar.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Animatedbg(
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Welcome,",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontFamily: "Geist",
                                  fontVariations: const [
                                    FontVariation('wght', 400),
                                  ],
                                  color: AppColors.muted,
                                ),
                              ),
                              Text(
                                "Username",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontFamily: "Geist_mono",
                                  fontVariations: const [
                                    FontVariation('wght', 700),
                                  ],
                                  color: AppColors.primaryText,
                                  letterSpacing: 0,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColors.elevated,
                            child: Icon(
                              LucideIcons.search,
                              color: AppColors.primaryText,
                              size: 20,
                            ),
                          ),
                          SizedBox(width: 10),
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColors.elevated,
                            child: Icon(
                              LucideIcons.bell,
                              color: AppColors.primaryText,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      Container(
                        height: 140,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.darkBlue.withValues(alpha: .5),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.muted.withValues(alpha: .2),
                            width: .1,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            children: [
                              Positioned(
                                top: -30,
                                left: 230,
                                child: Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.warning.withValues(
                                          alpha: .2,
                                        ),
                                        spreadRadius: 15,
                                        blurRadius: 30,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 30,
                                          width: 130,
                                          decoration: BoxDecoration(
                                            color: AppColors.warning.withValues(
                                              alpha: .3,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                LucideIcons.flame,
                                                color: AppColors.warning,
                                                size: 12,
                                              ),
                                              SizedBox(width: 5),
                                              Text(
                                                "12-day Streak",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: "Geist",
                                                  fontVariations: const [
                                                    FontVariation('wght', 600),
                                                  ],
                                                  color: AppColors.warning,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: "4.5",
                                                style: TextStyle(
                                                  fontSize: 36,
                                                  fontFamily: "Geist",
                                                  fontVariations: const [
                                                    FontVariation('wght', 700),
                                                  ],
                                                  color: AppColors.primaryText,
                                                  wordSpacing: 0,
                                                  letterSpacing: 0,
                                                ),
                                              ),
                                              TextSpan(
                                                text: "/ 6 hrs",
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: "Geist",
                                                  fontVariations: const [
                                                    FontVariation('wght', 400),
                                                  ],
                                                  color: AppColors.muted,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          "Today's study goal",
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: "Geist",
                                            fontVariations: const [
                                              FontVariation('wght', 400),
                                            ],
                                            color: AppColors.muted,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Container(
                                          height: 90,
                                          width: 90,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                          ),
                                          child: CircularProgressIndicator(
                                            value: 0.75,
                                            strokeWidth: 10,
                                            backgroundColor: AppColors.muted
                                                .withValues(alpha: .2),
                                            valueColor: AlwaysStoppedAnimation(
                                              AppGradients
                                                  .blueAmbientLight
                                                  .colors
                                                  .first,
                                            ),
                                            strokeCap: StrokeCap.round,
                                          ),
                                        ),
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              "75%",
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontFamily: "Geist",
                                                fontVariations: const [
                                                  FontVariation('wght', 700),
                                                ],
                                                color: AppColors.primaryText,
                                              ),
                                            ),
                                            Text(
                                              "goal",
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontFamily: "Geist",
                                                fontVariations: const [
                                                  FontVariation('wght', 400),
                                                ],
                                                color: AppColors.muted
                                                    .withValues(alpha: .4),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          dashboardBtns.length,
                          (index) => Container(
                            height: 110,
                            width: 100,
                            decoration: BoxDecoration(
                              color: AppColors.darkBlue.withValues(alpha: .6),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.muted.withValues(alpha: .2),
                                width: .1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: dashboardBtns[index].bgcolor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    dashboardBtns[index].icon,
                                    color: dashboardBtns[index].iconcolor,
                                    size: 25,
                                  ),
                                ),
                                SizedBox(height: 7),
                                Text(
                                  dashboardBtns[index].title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Geist",
                                    fontVariations: const [
                                      FontVariation('wght', 500),
                                    ],
                                    color: AppColors.primaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        height: 90,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.darkBlue.withValues(alpha: .5),
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: AppColors.blue, width: .3),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.blue.withValues(alpha: .2),
                              spreadRadius: 13,
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  color: AppColors.blue.withValues(alpha: .3),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  LucideIcons.sparkles,
                                  color: AppColors.blue,
                                  size: 25,
                                ),
                              ),
                              SizedBox(width: 10),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Recommended session",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: "Geist",
                                      fontVariations: const [
                                        FontVariation('wght', 500),
                                      ],
                                      color: AppColors.primaryText,
                                    ),
                                  ),
                                  Text(
                                    "Review 8 weeks flashcards in\nNeuroscience",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontFamily: "Geist",
                                      fontVariations: const [
                                        FontVariation('wght', 400),
                                      ],
                                      color: AppColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              Icon(
                                LucideIcons.chevronRight,
                                color: AppColors.muted,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 35),
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Continue Learning",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: "Geist",
                                    fontVariations: const [
                                      FontVariation('wght', 600),
                                    ],
                                    color: AppColors.primaryText,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "See all",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Geist",
                                    fontVariations: const [
                                      FontVariation('wght', 500),
                                    ],
                                    color: AppColors.blue,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 15),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: BouncingScrollPhysics(),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: List.generate(
                                  courseData.length,
                                  (index) => Padding(
                                    padding: EdgeInsets.only(
                                      right: index == courseData.length - 1
                                          ? 0
                                          : 16,
                                    ),
                                    child: CourseContainer(
                                      title: courseData[index].title,
                                      course: courseData[index].course,
                                      timelength: courseData[index].timelength,
                                      color: courseData[index].color,
                                      progress: courseData[index].progress,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Study Activity",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: "Geist",
                                    fontVariations: const [
                                      FontVariation('wght', 600),
                                    ],
                                    color: AppColors.primaryText,
                                  ),
                                ),
                                Spacer(),
                                TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    "See all",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: "Geist",
                                      fontVariations: const [
                                        FontVariation('wght', 500),
                                      ],
                                      color: AppColors.blue,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Center(
                              child: Heatmap(
                                sessions: heat
                                    .map((item) => item.date)
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: SafeArea(child: Navbar()),
            ),
          ],
        ),
      ),
    );
  }
}
