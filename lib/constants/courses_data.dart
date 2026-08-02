import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';

class CoursesData {
  final String title;
  final String course;
  final String timelength;
  final Color color;
  final int progress;

  const CoursesData({
    required this.title,
    required this.course,
    required this.timelength,
    required this.color,
    required this.progress,
  });
}

final courseData = [
  CoursesData(
    title: "Synaptic Plasticity & Memory",
    course: "Neuroscience",
    timelength: "48 min",
    color: AppColors.blue,
    progress: 80,
  ),
  CoursesData(
    title: "Neucleophilic Substitutions\n SN1/SN2",
    course: "Organic Chemistry",
    timelength: "1hr 12min",
    color: AppColors.success,
    progress: 60,
  ),
  CoursesData(
    title: "Dymanic Programming",
    course: "Data Structures",
    timelength: "1hr 30min",
    color: AppColors.hoverPurple,
    progress: 40,
  ),
  CoursesData(
    title: "inflation & Monetary Policy",
    course: "Macroeconomics",
    timelength: "42min",
    color: AppColors.warning,
    progress: 20,
  ),
];
