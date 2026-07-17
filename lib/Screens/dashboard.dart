import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/constants/features_data.dart';
import 'package:lectureforge/widgets/statscard.dart';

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
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
