import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class DashboardBtns {
  final String title;
  final IconData icon;
  final Color iconcolor;
  final Color bgcolor;

  const DashboardBtns({
    required this.title,
    required this.icon,
    required this.iconcolor,
    required this.bgcolor,
  });
}

final dashboardBtns = [
  DashboardBtns(
    title: "Record",
    icon: LucideIcons.mic,
    iconcolor: AppColors.blue,
    bgcolor: AppColors.blue.withValues(alpha: .1),
  ),
  DashboardBtns(
    title: "Upload",
    icon: LucideIcons.fileUp,
    iconcolor: AppColors.success,
    bgcolor: AppColors.success.withValues(alpha: .1),
  ),
  DashboardBtns(
    title: "Tutor",
    icon: LucideIcons.sparkles,
    iconcolor: AppColors.hoverPurple,
    bgcolor: AppColors.hoverPurple.withValues(alpha: .2),
  ),
];
