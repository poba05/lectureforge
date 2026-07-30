import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/widgets/animatedbg.dart';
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
        backgroundColor: Colors.transparent,
        body: SafeArea(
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
                          fontSize: 12,
                          fontFamily: "Geist",
                          fontVariations: const [FontVariation('wght', 300)],
                          color: AppColors.muted,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "User",
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: "Geist",
                          fontVariations: const [FontVariation('wght', 700)],
                          color: AppColors.primaryText,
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
            ],
          ),
        ),
      ),
    );
  }
}
