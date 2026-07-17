import 'package:flutter/material.dart';
import 'package:lectureforge/constants/Colors.dart';

const List featuresData = [
  {
    "id": 1,
    "icon": Icons.mic_outlined,
    "title": "Record & transcribe",
    "description":
        "Capture any lecture live. Your words become structured notes before class ends.",
    "color": ColorConstraints.primaryAccent,
  },
  {
    "id": 2,
    "icon": Icons.layers_outlined,
    "title": "Forge Flashcards",
    "description":
        "Key concepts become a ready-to-study deck — automatically, not manually.",
    "color": ColorConstraints.glowAccent,
  },
  {
    "id": 3,
    "icon": Icons.map_outlined,
    "title": "Mastery Map",
    "description":
        "See your knowledge as a constellation. Watch gaps glow amber, strengths glow teal.",
    "color": ColorConstraints.secondaryAccent,
  },
  {
    "id": 4,
    "icon": Icons.star_border_outlined,
    "title": "AI Tutor-Always on",
    "description":
        "Stuck at midnight? Your tutor never sleeps. Ask anything, get clarity in seconds",
    "color": ColorConstraints.glowAccent,
  },
];

const List stats = [
  {
    "id": 1,
    "value": 14,
    "label": "day Streak",
    "icon": Icons.local_fire_department_outlined,
    "iconColor": ColorConstraints.primaryAccent,
    "fontColor": ColorConstraints.primaryAccent,
    "glow": true,
  },
  {
    "id": 2,
    "value": 248,
    "label": "Cards Studied",
    "icon": Icons.layers_outlined,
    "iconColor": ColorConstraints.glowAccent,
    "fontColor": ColorConstraints.textPrimary,
  },
  {
    "id": 3,
    "value": "18h",
    "label": "this month",
    "icon": Icons.schedule_outlined,
    "iconColor": ColorConstraints.secondaryAccent,
    "fontColor": ColorConstraints.textPrimary,
  },
];

const List continuestudy = [
  {
    "id": 1,
    "subject": "Biology",
    "topic": "Cell Biology",
    "percentage": .72,
    "bg": ColorConstraints.secondaryAccent,
  },
  {
    "id": 2,
    "subject": "Econs",
    "topic": "Keynesian Economics",
    "percentage": .43,
    "bg": ColorConstraints.primaryAccent,
  },
  {
    "id": 3,
    "subject": "History",
    "topic": "World War",
    "percentage": .33,
    "bg": ColorConstraints.primaryAccent,
  },
];
