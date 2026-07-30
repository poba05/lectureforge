import 'package:flutter/material.dart';
import 'package:lectureforge/Screens/dashboard.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/widgets/animatedbg.dart';
import 'package:lectureforge/widgets/custom_textfield.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class Authscreen extends StatefulWidget {
  const Authscreen({super.key});

  @override
  State<Authscreen> createState() => _AuthscreenState();
}

class _AuthscreenState extends State<Authscreen> {
  bool isLoginMode = true;

  // void _toggleMode() {
  //   setState(() {
  //     isLoginMode = !isLoginMode;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Animatedbg(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.cyan,
                    child: Text(
                      "LF",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: "Geist",
                        fontVariations: [FontVariation('wght', 700)],
                        color: AppColors.darkBlue,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    isLoginMode ? "Welcome back" : "Create account",
                    style: TextStyle(
                      fontFamily: "Geist",
                      fontVariations: const [FontVariation('wght', 700)],
                      fontSize: 30,
                      color: AppColors.primaryText,
                    ),
                  ),
                  Text(
                    isLoginMode
                        ? "Pick up where you left off"
                        : "Start forging knowledge today",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: "Geist",
                      fontVariations: const [FontVariation('wght', 300)],
                      color: AppColors.muted,
                    ),
                  ),
                  SizedBox(height: 30),

                  /// SLIDING CONTAINER
                  Container(
                    height: 54,
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.elevated,
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AnimatedAlign(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          alignment: isLoginMode
                              ? Alignment.centerLeft
                              : Alignment.centerRight,
                          child: FractionallySizedBox(
                            widthFactor: 0.5,
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF10171D),
                                borderRadius: BorderRadius.circular(23),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.05),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => isLoginMode = true),
                                behavior: HitTestBehavior.opaque,
                                child: Center(
                                  child: AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      color: isLoginMode
                                          ? Colors.white
                                          : Colors.white.withValues(alpha: 0.4),
                                      fontWeight: FontWeight.w600,
                                    ),
                                    child: const Text('Sign in'),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => isLoginMode = false),
                                behavior: HitTestBehavior.opaque,
                                child: Center(
                                  child: AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      color: isLoginMode
                                          ? Colors.white
                                          : Colors.white.withValues(alpha: 0.4),
                                      fontWeight: FontWeight.w600,
                                    ),
                                    child: const Text('Sign up'),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  /// FORM
                  isLoginMode ? loginform() : signupform(),

                  /// BUTTON
                  SizedBox(height: 20),
                  Center(
                    child: SizedBox(
                      width: 300,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder:
                                  (context, animation, secondaryAnimation) {
                                    return const Dashboard();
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
                        },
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
                              isLoginMode ? "Sign in" : "Create account",
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: "Geist",
                                fontVariations: const [
                                  FontVariation('wght', 700),
                                ],
                                color: AppColors.darkBlue,
                              ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              LucideIcons.arrowRight,
                              size: 18,
                              color: AppColors.darkBlue,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: AppColors.muted,
                            thickness: 1,
                            height: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            "Or",
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: "Geist",
                              fontVariations: const [
                                FontVariation('wght', 400),
                              ],
                              color: AppColors.muted,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: AppColors.muted,
                            thickness: 1,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  /// SOCIAL BUTTONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                            gradient: AppGradients.inputs,
                            borderRadius: BorderRadius.circular(27),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.05),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: .22),
                                blurRadius: 22,
                                spreadRadius: -4,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                LucideIcons.apple,
                                color: AppColors.primaryText,
                                size: 20,
                              ),
                              SizedBox(width: 5),
                              Text(
                                "Apple",
                                style: TextStyle(
                                  fontFamily: "Geist",
                                  fontVariations: const [
                                    FontVariation('wght', 400),
                                  ],
                                  fontSize: 16,
                                  color: AppColors.primaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                            gradient: AppGradients.inputs,
                            borderRadius: BorderRadius.circular(27),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.05),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: .22),
                                blurRadius: 22,
                                spreadRadius: -4,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                LucideIcons.globe,
                                color: AppColors.primaryText,
                                size: 20,
                              ),
                              SizedBox(width: 5),
                              Text(
                                "Google",
                                style: TextStyle(
                                  fontFamily: "Geist",
                                  fontVariations: const [
                                    FontVariation('wght', 400),
                                  ],
                                  fontSize: 16,
                                  color: AppColors.primaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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

Widget loginform() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CustomTextfield(icon: LucideIcons.mail, hint: "you@university.edu"),
      SizedBox(height: 10),
      CustomTextfield(
        icon: LucideIcons.lock,
        hint: "password",
        ispassword: true,
      ),
    ],
  );
}

Widget signupform() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CustomTextfield(icon: LucideIcons.user, hint: "Username"),
      SizedBox(height: 10),
      CustomTextfield(icon: LucideIcons.mail, hint: "you@university.edu"),
      SizedBox(height: 10),
      CustomTextfield(
        icon: LucideIcons.lock,
        hint: "Password",
        ispassword: true,
      ),
    ],
  );
}
