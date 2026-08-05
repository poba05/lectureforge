import 'package:flutter/material.dart';

class HeatmapModel {
  final DateTime date;

  const HeatmapModel({required this.date});
}

final heat = [
  HeatmapModel(date: DateTime.now()),
  HeatmapModel(date: DateTime.now()),
  HeatmapModel(date: DateTime.now().subtract(const Duration(days: 1))),
  HeatmapModel(date: DateTime.now().subtract(const Duration(days: 3))),
  HeatmapModel(date: DateTime.now().subtract(const Duration(days: 3))),
  HeatmapModel(date: DateTime.now().subtract(const Duration(days: 10))),
];
