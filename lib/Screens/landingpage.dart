import 'package:flutter/material.dart';
import 'package:lectureforge/Screens/authscreen.dart';
import 'package:lectureforge/constants/Colors.dart';
import 'package:lectureforge/constants/features_data.dart';
import 'package:lectureforge/widgets/primarybutton.dart';
import 'package:lectureforge/widgets/secondarybutton.dart';

class Landingpage extends StatelessWidget {
  const Landingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraints.background,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "LectureForge",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Fraunces_serif",
                          color: ColorConstraints.textPrimary,
                        ),
                      ),
                      Secondarybutton(
                        hPadding: 20,
                        vPadding: 10,
                        borderRadius: 50,
                        bcolor: ColorConstraints.background,
                        bdcolor: ColorConstraints.primaryAccent,
                        onPressed: () {},
                        child: Text(
                          "Sign in",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w100,
                            fontFamily: "Inter",
                            color: ColorConstraints.primaryAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  Container(
                    height: 30,
                    width: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.transparent,
                      border: Border.all(color: ColorConstraints.primaryAccent),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.local_fire_department_outlined,
                          color: ColorConstraints.primaryAccent,
                          size: 14,
                          shadows: [
                            BoxShadow(
                              color: ColorConstraints.primaryAccent,
                              blurRadius: 20,
                              spreadRadius: 20,
                            ),
                          ],
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "STUDY COMPANION",
                          style: TextStyle(
                            fontSize: 10,
                            fontFamily: "Inter",
                            fontVariations: const [FontVariation('wght', 700)],
                            color: ColorConstraints.primaryAccent,
                            shadows: [
                              BoxShadow(
                                color: ColorConstraints.primaryAccent,
                                blurRadius: 20,
                                spreadRadius: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Turn every lecture",
                    style: TextStyle(
                      fontSize: 33,
                      fontFamily: "Fraunces_serif",
                      color: ColorConstraints.textPrimary,
                      fontVariations: const [FontVariation('wght', 700)],
                    ),
                  ),
                  SizedBox(height: 5),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "into",
                          style: TextStyle(
                            fontFamily: "Fraunces_serif",
                            fontStyle: FontStyle.italic,
                            fontSize: 29,
                            color: ColorConstraints.primaryAccent,
                            fontVariations: const [FontVariation('wght', 700)],
                            shadows: [
                              BoxShadow(
                                color: ColorConstraints.primaryAccent,
                                blurRadius: 20,
                                spreadRadius: 20,
                              ),
                            ],
                          ),
                        ),
                        TextSpan(
                          text: " tomorrow's A.",
                          style: TextStyle(
                            fontFamily: "Fraunces_serif",
                            fontSize: 29,
                            color: ColorConstraints.textPrimary,
                            fontVariations: const [FontVariation('wght', 700)],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Record, upload, or paste your lecture.\n"
                    "LectureForge forges notes, flashcards,\n"
                    "and quizzes — before you finish your\n"
                    "coffee.",
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "Inter",
                      color: ColorConstraints.textSecondary,
                      fontVariations: const [FontVariation('wght', 500)],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40),
                  Primarybutton(
                    hPadding: 60,
                    vPadding: 16,
                    onPressed: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  const Authscreen(isSignIn: true),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: child,
                                );
                              },
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Get Started",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "Inter",
                            color: ColorConstraints.background,
                            fontVariations: const [FontVariation('wght', 600)],
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.arrow_forward,
                          color: ColorConstraints.background,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Learn for free. Go further with Premium.",
                    style: TextStyle(
                      fontSize: 10,
                      fontFamily: "Inter",
                      fontVariations: const [FontVariation('wght', 300)],
                      color: ColorConstraints.textSecondary,
                    ),
                  ),
                  SizedBox(height: 60),
                  Container(
                    height: 350,
                    width: 300,
                    decoration: BoxDecoration(
                      color: ColorConstraints.cards,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: ColorConstraints.primaryAccent,
                          blurRadius: 10,
                          spreadRadius: -2,
                          offset: Offset(0, 30),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        height: 310,
                        width: 260,
                        decoration: BoxDecoration(
                          color: ColorConstraints.background,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Good morning, Amara.",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontFamily: "Fraunces_serif",
                                  color: ColorConstraints.textPrimary,
                                  fontVariations: const [
                                    FontVariation('wght', 500),
                                  ],
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "3 topics need review",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Inter",
                                  fontVariations: const [
                                    FontVariation('wght', 300),
                                  ],
                                  color: ColorConstraints.textSecondary,
                                ),
                              ),
                              SizedBox(height: 15),
                              Container(
                                height: 50,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: ColorConstraints.cards,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.local_fire_department_outlined,
                                      color: ColorConstraints.primaryAccent,
                                      size: 20,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "14",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontFamily: "Jetbrains_mono",
                                        fontVariations: const [
                                          FontVariation('wght', 700),
                                        ],
                                        color: ColorConstraints.primaryAccent,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "day streak",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: "Inter",
                                        fontVariations: const [
                                          FontVariation('wght', 300),
                                        ],
                                        color: ColorConstraints.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10),
                              GridView.count(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 1.6,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: ColorConstraints.cards,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: ColorConstraints
                                                .primaryAccent
                                                .withOpacity(0.15),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.mic_outlined,
                                            color:
                                                ColorConstraints.primaryAccent,
                                            size: 16,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          "Record",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontFamily: "Inter",
                                            fontVariations: const [
                                              FontVariation('wght', 300),
                                            ],
                                            color: ColorConstraints.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: ColorConstraints.cards,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: ColorConstraints.glowAccent
                                                .withOpacity(0.15),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.upload_outlined,
                                            color: ColorConstraints.glowAccent,
                                            size: 16,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          "Upload",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontFamily: "Inter",
                                            fontVariations: const [
                                              FontVariation('wght', 300),
                                            ],
                                            color: ColorConstraints.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Padding(
                                padding: const EdgeInsets.only(left: 6.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    CircularProgressIndicator(
                                      value: .7,
                                      strokeWidth: 3,
                                      strokeCap: StrokeCap.round,
                                      backgroundColor: ColorConstraints.cards,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        ColorConstraints.secondaryAccent,
                                      ),
                                    ),
                                    CircularProgressIndicator(
                                      value: .5,
                                      strokeWidth: 3,
                                      strokeCap: StrokeCap.round,
                                      backgroundColor: ColorConstraints.cards,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        ColorConstraints.primaryAccent,
                                      ),
                                    ),
                                    CircularProgressIndicator(
                                      value: .3,
                                      strokeWidth: 3,
                                      strokeCap: StrokeCap.round,
                                      backgroundColor: ColorConstraints.cards,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        ColorConstraints.primaryAccent,
                                      ),
                                    ),
                                    Text(
                                      "Mastery Rings",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontFamily: "Inter",
                                        fontVariations: const [
                                          FontVariation("wght", 300),
                                        ],
                                        color: ColorConstraints.textSecondary,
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
                  ),
                  SizedBox(height: 70),
                  Text(
                    "Everything you need, forged from\nyour lectures",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: "Fraunces_serif",
                      fontVariations: const [FontVariation('wght', 500)],
                      color: ColorConstraints.textPrimary,
                    ),
                  ),
                  SizedBox(height: 30),
                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.8,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: featuresData.map((feature) {
                      final Map<String, dynamic> data =
                          feature as Map<String, dynamic>;
                      return Container(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 16,
                          bottom: 10,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstraints.cards,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: (data['color'] as Color).withOpacity(
                                  0.15,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                data['icon'] as IconData,
                                color: data['color'] as Color,
                                size: 20,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              data['title'] as String,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                fontFamily: "Inter",
                                color: ColorConstraints.textPrimary,
                              ),
                            ),
                            SizedBox(height: 6),
                            Expanded(
                              child: Text(
                                data['description'] as String,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontFamily: "Inter",
                                  color: ColorConstraints.textSecondary,
                                  height: 1.3,
                                ),
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 40),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "The Lamp is still on. ",
                          style: TextStyle(
                            fontSize: 20,
                            color: ColorConstraints.textPrimary,
                            fontFamily: "Fraunces_serif",
                            fontVariations: const [FontVariation('wght', 500)],
                          ),
                        ),
                        TextSpan(
                          text: "Are you ",
                          style: TextStyle(
                            fontSize: 20,
                            fontFamily: "Fraunces_serif",
                            color: ColorConstraints.primaryAccent,
                            fontVariations: const [FontVariation('wght', 500)],
                          ),
                        ),
                        TextSpan(
                          text: "\nstudying?",
                          style: TextStyle(
                            fontSize: 20,
                            fontFamily: "Fraunces_serif",
                            color: ColorConstraints.primaryAccent,
                            fontVariations: const [FontVariation('wght', 500)],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Why wait?\nlets turn your lectures to success",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "Inter",
                      fontVariations: const [FontVariation('wght', 500)],
                      color: ColorConstraints.textSecondary,
                    ),
                  ),
                  SizedBox(height: 20),
                  Primarybutton(
                    hPadding: 30,
                    vPadding: 14,
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Start forging for free",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "Inter",
                            fontVariations: const [FontVariation('wght', 500)],
                            color: ColorConstraints.background,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward,
                          color: ColorConstraints.background,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
