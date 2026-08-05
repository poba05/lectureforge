import 'package:flutter/material.dart';
import 'package:lectureforge/Screens/dashboard.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class Navbarlist {
  final IconData icon;
  final void Function(BuildContext) onPressed;

  Navbarlist({required this.icon, required this.onPressed});
}

final List<Navbarlist> navbarItems = [
  Navbarlist(
    icon: LucideIcons.house,
    onPressed: (BuildContext context) {
      // Handle home button press
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: Dashboard(),
              ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: Duration(milliseconds: 500),
        ),
      );
    },
  ),
  Navbarlist(
    icon: LucideIcons.library,
    onPressed: (BuildContext context) {
      // Handle library button press
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: Dashboard(),
              ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: Duration(milliseconds: 500),
        ),
      );
    },
  ),
  Navbarlist(
    icon: LucideIcons.sparkles,
    onPressed: (BuildContext context) {
      // Handle favorites button press
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: Dashboard(),
              ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: Duration(milliseconds: 500),
        ),
      );
    },
  ),
  Navbarlist(
    icon: LucideIcons.trendingUp,
    onPressed: (BuildContext context) {
      // Handle trending button press
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: Dashboard(),
              ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: Duration(milliseconds: 500),
        ),
      );
    },
  ),
  Navbarlist(
    icon: LucideIcons.user,
    onPressed: (BuildContext context) {
      // Handle profile button press
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: Dashboard(),
              ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: Duration(milliseconds: 500),
        ),
      );
    },
  ),
];
