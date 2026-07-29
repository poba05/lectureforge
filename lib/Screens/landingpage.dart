import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lectureforge/Screens/authscreen.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/constants/onboarding_data.dart';
import 'package:lectureforge/widgets/animatedbg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class Landingpage extends StatefulWidget {
  const Landingpage({super.key});

  @override
  State<Landingpage> createState() => _LandingpageState();
}

class _LandingpageState extends State<Landingpage>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  int currentPage = 0;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage == pages.length - 1) return;
    setState(() {
      currentPage++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final page = pages[currentPage];
    return Animatedbg(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) {
                          return const Authscreen();
                        },
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                              return FadeTransition(
                                opacity: animation,
                                child: child,
                              );
                            },
                        transitionDuration: const Duration(milliseconds: 500),
                      ),
                    );
                  },
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      fontFamily: "Geist_mono",
                      fontVariations: const [FontVariation('wght', 500)],
                      fontSize: 14,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ),
              Spacer(),
              Center(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (_, child) {
                    final value = sin(_controller.value * 2 * pi) * 10;

                    return Transform.translate(
                      offset: Offset(0, value),
                      child: child,
                    );
                  },
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,

                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: Tween(begin: .8, end: 1.0).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      key: ValueKey(currentPage),
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        color: AppColors.darkBlue,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(width: .1, color: AppColors.muted),
                        boxShadow: [
                          BoxShadow(
                            color: page.color,
                            blurRadius: 30,
                            spreadRadius: -5,
                            offset: Offset(0, 10),
                          ),
                          BoxShadow(
                            color: AppColors.primaryText,
                            blurRadius: 2,
                            spreadRadius: 0,
                            offset: Offset(0, -1),
                          ),
                        ],
                      ),
                      child: Icon(page.icon, size: 40, color: page.color),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),

              /// CONTENT
              Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  switchInCurve: Curves.easeOutQuart,
                  switchOutCurve: Curves.easeInQuart,

                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(.15, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    key: ValueKey(currentPage),
                    children: [
                      Text(
                        page.title,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: "Geist",
                          fontVariations: const [FontVariation('wght', 700)],
                          color: AppColors.primaryText,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        page.subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: "Geist",
                          fontVariations: const [FontVariation('wght', 400)],
                          color: AppColors.muted,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),

              /// INDICATORS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(pages.length, (index) {
                  final active = index == currentPage;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    width: active ? 26 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? AppColors.blue : AppColors.muted,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  );
                }),
              ),
              SizedBox(height: 20),

              /// Button
              SizedBox(
                width: 300,
                height: 50,
                child: ElevatedButton(
                  onPressed: currentPage == pages.length - 1
                      ? () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder:
                                  (context, animation, secondaryAnimation) {
                                    return const Authscreen();
                                  },
                              transitionsBuilder:
                                  (
                                    context,
                                    animation,
                                    secondaryAnimation,
                                    child,
                                  ) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    );
                                  },
                              transitionDuration: const Duration(
                                milliseconds: 500,
                              ),
                            ),
                          );
                        }
                      : nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        currentPage == pages.length - 1
                            ? "Get Started"
                            : "Continue",
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: "Geist",
                          fontVariations: const [FontVariation('wght', 700)],
                          color: AppColors.darkBlue,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(
                        LucideIcons.arrowRight,
                        size: 14,
                        color: AppColors.darkBlue,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
