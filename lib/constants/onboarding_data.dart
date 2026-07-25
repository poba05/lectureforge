import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class OnboardingModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const OnboardingModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

const pages = [
  OnboardingModel(
    title: "Capture Every Word",
    subtitle:
        "Record lectures or drop in PDFs. LectureForge\ntranscribes and understands everything in\nreal time.",
    icon: LucideIcons.mic,
    color: AppColors.blue,
  ),

  OnboardingModel(
    title: "AI does the heavy lifting",
    subtitle:
        "Instantly generate structured notes, flashcards,\nand quizzes — then learn with a tutor that\nnever sleeps",
    icon: LucideIcons.sparkles,
    color: AppColors.hoverPurple,
  ),

  OnboardingModel(
    title: "Watch mastery grow",
    subtitle:
        "Track knowledge with living skill trees\nand mastery graphs designed to keep\nyou motivated.",
    icon: LucideIcons.trendingUp,
    color: AppColors.success,
  ),
];
