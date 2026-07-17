import 'package:flutter/material.dart';
import 'package:lectureforge/Screens/dashboard.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/widgets/conditionalbutton.dart';
import 'package:lectureforge/widgets/secondarybutton.dart';

class Authscreen extends StatefulWidget {
  final bool isSignIn;
  const Authscreen({super.key, required this.isSignIn});

  @override
  State<Authscreen> createState() => _AuthscreenState();
}

class _AuthscreenState extends State<Authscreen> {
  late bool _isSignIn;

  @override
  void initState() {
    super.initState();
    _isSignIn = widget.isSignIn;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraints.background,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back,
                        color: ColorConstraints.textSecondary,
                        size: 16,
                      ),
                      SizedBox(width: 5),
                      Text(
                        "Back",
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Inter",
                          fontVariations: const [FontVariation('wght', 400)],
                          color: ColorConstraints.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "LectureForge",
                  style: TextStyle(
                    fontSize: 22,
                    fontFamily: "Fraunces_serif",
                    color: ColorConstraints.textPrimary,
                    fontVariations: const [FontVariation('wght', 700)],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  _isSignIn ? "Welcome back" : "Light the lamp",
                  style: TextStyle(
                    fontSize: 28,
                    fontFamily: "Fraunces_serif",
                    fontVariations: const [FontVariation('wght', 500)],
                    color: ColorConstraints.textPrimary,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  _isSignIn
                      ? "Sign back in to your Study sanctuary"
                      : "Create your Account and start forging notes",
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: "Inter",
                    fontVariations: const [FontVariation('wght', 300)],
                    color: ColorConstraints.textSecondary,
                  ),
                ),
                SizedBox(height: 35),
                Container(
                  width: 320,
                  height: 50,
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: ColorConstraints.cards,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        alignment: _isSignIn
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        child: FractionallySizedBox(
                          widthFactor: 0.5,
                          child: Container(
                            decoration: BoxDecoration(
                              color: ColorConstraints.primaryAccent.withValues(
                                alpha: 0.3,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => setState(() => _isSignIn = true),
                              child: Center(
                                child: Text(
                                  "Sign In",
                                  style: TextStyle(
                                    fontFamily: "Inter",
                                    fontVariations: const [
                                      FontVariation('wght', 700),
                                    ],
                                    color: _isSignIn
                                        ? ColorConstraints.primaryAccent
                                        : ColorConstraints.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => setState(() => _isSignIn = false),
                              child: Center(
                                child: Text(
                                  "Create Account",
                                  style: TextStyle(
                                    fontFamily: "Inter",
                                    fontVariations: const [
                                      FontVariation('wght', 700),
                                    ],
                                    color: _isSignIn
                                        ? ColorConstraints.textSecondary
                                        : ColorConstraints.primaryAccent,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                // Login Form / Register Form
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  switchInCurve: Curves.easeInOut,
                  switchOutCurve: Curves.easeInOut,
                  child: _isSignIn ? LoginForm() : RegisterForm(),
                ),
                SizedBox(height: 20),
                // Sign In / Create Account Button
                SizedBox(
                  width: double.infinity,
                  child: Conditionalbutton(
                    onPressed: () {
                      _isSignIn
                          ? Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) {
                                      return Dashboard();
                                    },
                              ),
                            )
                          : Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) {
                                      return Authscreen(isSignIn: true);
                                    },
                              ),
                            );
                    },
                    color: ColorConstraints.primaryAccent,
                    hpadding: 15,
                    vpadding: 15,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          _isSignIn ? "Sign In" : "Create my Account",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "Inter",
                            fontVariations: const [FontVariation('wght', 700)],
                            color: ColorConstraints.textPrimary,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.arrow_forward,
                          color: ColorConstraints.textPrimary,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: ColorConstraints.cards,
                          thickness: 2,
                        ),
                      ),
                      Text(
                        "  or continue with  ",
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: "Inter",
                          fontVariations: const [FontVariation('wght', 400)],
                          color: ColorConstraints.textSecondary,
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: ColorConstraints.cards,
                          thickness: 2,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Google Button
                    Secondarybutton(
                      onPressed: () {},
                      hPadding: 39,
                      vPadding: 15,
                      borderRadius: 10,
                      bcolor: ColorConstraints.cards,
                      bdcolor: ColorConstraints.textSecondary.withValues(
                        alpha: 0.2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "lib/assets/images/google.png",
                            height: 20,
                            width: 20,
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Google",
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: "Inter",
                              fontVariations: const [
                                FontVariation('wght', 700),
                              ],
                              color: ColorConstraints.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Apple Button
                    Secondarybutton(
                      onPressed: () {},
                      hPadding: 39,
                      vPadding: 15,
                      borderRadius: 10,
                      bcolor: ColorConstraints.cards,
                      bdcolor: ColorConstraints.textSecondary.withValues(
                        alpha: 0.2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.apple,
                            size: 20,
                            color: ColorConstraints.textSecondary,
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Apple",
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: "Inter",
                              fontVariations: const [
                                FontVariation('wght', 700),
                              ],
                              color: ColorConstraints.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                // Privacy Policy Text
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "By continuing you agree to our ",
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Inter",
                          fontVariations: const [FontVariation('wght', 300)],
                          color: ColorConstraints.textSecondary,
                        ),
                      ),
                      TextSpan(
                        text: "Terms ",
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Inter",
                          fontVariations: const [FontVariation('wght', 300)],
                          color: ColorConstraints.primaryAccent,
                        ),
                      ),
                      TextSpan(
                        text: "and ",
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Inter",
                          fontVariations: const [FontVariation('wght', 300)],
                          color: ColorConstraints.textSecondary,
                        ),
                      ),
                      TextSpan(
                        text: "Privacy Policy",
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Inter",
                          fontVariations: const [FontVariation('wght', 300)],
                          color: ColorConstraints.primaryAccent,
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
    );
  }
}

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Name",
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 700)],
            color: ColorConstraints.textSecondary,
          ),
        ),
        SizedBox(height: 5),
        TextFormField(
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 400)],
            color: ColorConstraints.textSecondary,
          ),
          cursorColor: ColorConstraints.textPrimary,
          decoration: InputDecoration(
            hintText: "Amara Osei",
            hintStyle: TextStyle(
              fontFamily: "Inter",
              fontSize: 14,
              fontVariations: const [FontVariation('wght', 400)],
              color: ColorConstraints.textSecondary,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.textSecondary.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.glowAccent,
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: ColorConstraints.cards,
          ),
        ),
        SizedBox(height: 20),
        Text(
          "Email Address",
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 700)],
            color: ColorConstraints.textSecondary,
          ),
        ),
        SizedBox(height: 5),
        TextFormField(
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 400)],
            color: ColorConstraints.textSecondary,
          ),
          cursorColor: ColorConstraints.textPrimary,
          decoration: InputDecoration(
            hintText: "Enter your Email Address",
            hintStyle: TextStyle(
              fontFamily: "Inter",
              fontSize: 14,
              fontVariations: const [FontVariation('wght', 400)],
              color: ColorConstraints.textSecondary,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.textSecondary.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.glowAccent,
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: ColorConstraints.cards,
          ),
        ),
        SizedBox(height: 20),
        Text(
          "Password",
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 700)],
            color: ColorConstraints.textSecondary,
          ),
        ),
        SizedBox(height: 5),
        TextFormField(
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 400)],
            color: ColorConstraints.textSecondary,
          ),
          cursorColor: ColorConstraints.textPrimary,
          decoration: InputDecoration(
            hintText: "Enter your password",
            hintStyle: TextStyle(
              fontFamily: "Inter",
              fontSize: 14,
              fontVariations: const [FontVariation('wght', 400)],
              color: ColorConstraints.textSecondary,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.textSecondary.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.glowAccent,
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: ColorConstraints.cards,
          ),
        ),
        SizedBox(height: 20),
        Text(
          "Confirm Password",
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 700)],
            color: ColorConstraints.textSecondary,
          ),
        ),
        SizedBox(height: 5),
        TextFormField(
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 400)],
            color: ColorConstraints.textSecondary,
          ),
          cursorColor: ColorConstraints.textPrimary,
          decoration: InputDecoration(
            hintText: "Enter your password",
            hintStyle: TextStyle(
              fontFamily: "Inter",
              fontSize: 14,
              fontVariations: const [FontVariation('wght', 400)],
              color: ColorConstraints.textSecondary,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.textSecondary.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.glowAccent,
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: ColorConstraints.cards,
          ),
        ),
      ],
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isPasswordVisible = false;
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Email Address",
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 700)],
            color: ColorConstraints.textSecondary,
          ),
        ),
        SizedBox(height: 5),
        TextFormField(
          controller: emailcontroller,
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 400)],
            color: ColorConstraints.textSecondary,
          ),
          cursorColor: ColorConstraints.textPrimary,
          decoration: InputDecoration(
            hintText: "Enter your email address",
            hintStyle: TextStyle(
              fontFamily: "Inter",
              fontSize: 14,
              fontVariations: const [FontVariation('wght', 400)],
              color: ColorConstraints.textSecondary,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.textSecondary.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.glowAccent,
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: ColorConstraints.cards,
          ),
        ),
        SizedBox(height: 20),
        Text(
          "Password",
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 700)],
            color: ColorConstraints.textSecondary,
          ),
        ),
        SizedBox(height: 5),
        TextFormField(
          controller: passwordcontroller,
          style: TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontVariations: const [FontVariation('wght', 400)],
            color: ColorConstraints.textSecondary,
          ),
          cursorColor: ColorConstraints.textPrimary,
          decoration: InputDecoration(
            hintText: "Enter your password",
            suffixIcon: IconButton(
              icon: Icon(
                _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                color: ColorConstraints.textSecondary,
                size: 18,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            ),
            hintStyle: TextStyle(
              fontFamily: "Inter",
              fontSize: 14,
              fontVariations: const [FontVariation('wght', 400)],
              color: ColorConstraints.textSecondary,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.textSecondary.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ColorConstraints.glowAccent,
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: ColorConstraints.cards,
          ),
        ),
        SizedBox(height: 10),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: Text(
              "Forgot Password?",
              style: TextStyle(
                fontFamily: "Inter",
                fontSize: 12,
                fontVariations: const [FontVariation('wght', 500)],
                color: ColorConstraints.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
