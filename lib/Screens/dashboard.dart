import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/constants/features_data.dart';
import 'package:lectureforge/widgets/editablecontainer.dart';
import 'package:lectureforge/widgets/glowingpill.dart';
import 'package:lectureforge/widgets/statscard.dart';
import 'package:lectureforge/widgets/weekdayindicator.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraints.background,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -120,
            right: -200,
            child: Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                boxShadow: [
                  BoxShadow(
                    color: ColorConstraints.primaryAccent.withValues(
                      alpha: 0.2,
                    ),
                    blurRadius: 150,
                    spreadRadius: 160,
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Welcome, ",
                                  style: TextStyle(
                                    color: ColorConstraints.textPrimary,
                                    fontSize: 24,
                                    fontFamily: "Fraunces_serif",
                                    fontVariations: const [
                                      FontVariation('wght', 500),
                                    ],
                                  ),
                                ),
                                TextSpan(
                                  text: "Username.",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: ColorConstraints.textPrimary,
                                    fontFamily: "Fraunces_serif",
                                    fontVariations: const [
                                      FontVariation('wght', 500),
                                    ],
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 5),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Exam in ",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: ColorConstraints.textSecondary,
                                    fontFamily: "Inter",
                                    fontVariations: const [
                                      FontVariation('wght', 300),
                                    ],
                                  ),
                                ),
                                TextSpan(
                                  text: "5 days ",
                                  style: TextStyle(
                                    color: ColorConstraints.primaryAccent,
                                    fontSize: 12,
                                    fontFamily: "Inter",
                                    fontVariations: const [
                                      FontVariation('wght', 500),
                                    ],
                                  ),
                                ),
                                TextSpan(
                                  text: "· 3 topics need review",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: ColorConstraints.textSecondary,
                                    fontFamily: "Inter",
                                    fontVariations: const [
                                      FontVariation('wght', 300),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: ColorConstraints.primaryAccent,
                          ),
                        ),
                        child: CircleAvatar(
                          backgroundColor: ColorConstraints.primaryAccent
                              .withValues(alpha: 0.2),
                          child: Text(
                            "A",
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: "Inter",
                              fontVariations: const [
                                FontVariation('wght', 500),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(stats.length, (index) {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Statscard(
                            height: 95,
                            glow: stats[index]['glow'] ?? false,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  stats[index]['icon'],
                                  color: stats[index]['iconColor'],
                                  size: 20,
                                ),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    stats[index]['value'].toString(),
                                    style: TextStyle(
                                      color: stats[index]['fontColor'],
                                      fontSize: 26,
                                      fontFamily: "Jetbrains_mono",
                                      fontVariations: const [
                                        FontVariation('wght', 700),
                                      ],
                                    ),
                                  ),
                                ),
                                Text(
                                  stats[index]['label']
                                      .toString()
                                      .toLowerCase(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: stats[index]['id'] == 1
                                        ? ColorConstraints.primaryAccent
                                        : ColorConstraints.textSecondary,
                                    fontSize: 10,
                                    fontFamily: "Inter",
                                    fontVariations: const [
                                      FontVariation('wght', 300),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 30),
                  Weekdayindicator(selectedIndex: DateTime.now().weekday - 1),
                  SizedBox(height: 30),
                  Container(
                    clipBehavior: Clip.hardEdge,
                    height: 90,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: ColorConstraints.cards,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: ColorConstraints.primaryAccent.withValues(
                          alpha: .45,
                        ),
                        width: .5,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -20,
                          right: -10,
                          child: Container(
                            height: 120,
                            width: 120,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: ColorConstraints.primaryAccent
                                      .withValues(alpha: .35),
                                  blurRadius: 60,
                                  spreadRadius: 30,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                                left: 16,
                                bottom: 16,
                                right: 20,
                              ),
                              child: GlowingPill(
                                child: Icon(
                                  Icons.mic_none,
                                  size: 28,
                                  color: ColorConstraints.background,
                                ),
                              ),
                            ),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 24,
                                  right: 64,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Record a Lecture",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontFamily: "Inter",
                                        fontVariations: const [
                                          FontVariation("wght", 700),
                                        ],
                                        color: ColorConstraints.textPrimary,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      "Tap to Start live capture",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: "Inter",
                                        fontVariations: const [
                                          FontVariation("wght", 500),
                                        ],
                                        color: ColorConstraints.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Center(
                              child: Icon(
                                Icons.arrow_forward,
                                color: ColorConstraints.primaryAccent,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 60,
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: ColorConstraints.cards,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: ColorConstraints.glowAccent,
                        width: .5,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: .start,
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: ColorConstraints.glowAccent.withValues(
                              alpha: .2,
                            ),
                          ),
                          child: Icon(
                            Icons.file_upload_outlined,
                            size: 20,
                            color: ColorConstraints.glowAccent,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Upload PDF or Slides",
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: "Inter",
                            fontVariations: [FontVariation('wght', 700)],
                            color: ColorConstraints.textPrimary,
                          ),
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 20,
                          color: ColorConstraints.glowAccent,
                        ),
                        SizedBox(width: 2),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                  Container(
                    decoration: BoxDecoration(color: Colors.transparent),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Continue studying",
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: "Fraunces_serif",
                                fontVariations: [FontVariation("wght", 700)],
                                color: ColorConstraints.textPrimary,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  "See all",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: "Inter",
                                    fontVariations: [
                                      FontVariation("wght", 500),
                                    ],
                                    color: ColorConstraints.textSecondary,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: ColorConstraints.textSecondary,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(continuestudy.length, (
                              index,
                            ) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 12.0),
                                child: SizedBox(
                                  width: 180,
                                  height: 100,
                                  child: Editablecontainer(
                                    bg: ColorConstraints.cards,
                                    borderRadius: 12,
                                    borderColor: ColorConstraints.textSecondary
                                        .withValues(alpha: .2),
                                    borderWidth: 1,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color:
                                                    continuestudy[index]["bg"],
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Text(
                                                continuestudy[index]["subject"],
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontFamily: "Inter",
                                                  fontVariations: const [
                                                    FontVariation("wght", 500),
                                                  ],
                                                  color: ColorConstraints
                                                      .textPrimary,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                value:
                                                    continuestudy[index]["percentage"]
                                                        .toDouble(),
                                                strokeWidth: 3,
                                                strokeCap: StrokeCap.round,
                                                backgroundColor:
                                                    ColorConstraints.cards,
                                                valueColor:
                                                    AlwaysStoppedAnimation<Color>(
                                                      continuestudy[index]["bg"],
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          continuestudy[index]["topic"],
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: "Inter",
                                            fontVariations: const [
                                              FontVariation("wght", 600),
                                            ],
                                            color: ColorConstraints.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
