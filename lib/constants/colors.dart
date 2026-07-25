import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBG = Color(0xFF09090B);
  static const Color secondaryBG = Color(0xFF111113);
  static const Color surface = Color(0xFF18181B);
  static const Color elevated = Color(0xFF222225);
  static const Color primaryPurple = Color(0xFF7C3AED); //3
  static const Color hoverPurple = Color(0xFF8B5CF6);
  static const Color glowPurple = Color(0xFFA855F7); //4
  static const Color blue = Color(0xFF3B82F6);
  static const Color cyan = Color(0xFF06B6D4); //1
  static const Color pink = Color(0xFFEC4899); //5
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color primaryText = Color(0xFFFFFFFF);
  static const Color secondaryText = Color(0xFFD4D4D8);
  static const Color muted = Color(0xFFA1A1AA);
  static const Color darkBlue = Color(0xFF111827);
  static const Color indigo = Color(0xFF312E81);
  static const Color extra = Color(0xFF27272A);
  static const Color green = Color(0xFF194040);
}

class AppGradients {
  static const LinearGradient heroBackground = LinearGradient(
    colors: [
      AppColors.primaryBG,
      AppColors.darkBlue,
      AppColors.indigo,
      AppColors.primaryPurple,
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.25, 0.65, 1.0],
  );

  static const LinearGradient primaryButton = LinearGradient(
    colors: [
      AppColors.primaryPurple,
      AppColors.hoverPurple,
      AppColors.glowPurple,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient dashboardCards = LinearGradient(
    colors: [AppColors.surface, AppColors.extra],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 1.0],
  );

  static const LinearGradient glassCards = LinearGradient(
    colors: [AppColors.primaryText, AppColors.secondaryText],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 1.0],
  );

  static const LinearGradient inputs = LinearGradient(
    colors: [Color(0xFF1A1A1D), AppColors.secondaryBG],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 1.0],
  );

  static const LinearGradient premiumCards = LinearGradient(
    colors: [
      AppColors.indigo,
      AppColors.primaryPurple,
      AppColors.hoverPurple,
      AppColors.pink,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.4, 0.7, 1.0],
  );

  static const LinearGradient borderGradient = LinearGradient(
    colors: [AppColors.primaryPurple, AppColors.hoverPurple, AppColors.cyan],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.0, 0.5, 1.0],
  );

  static final RadialGradient aiOrb = RadialGradient(
    center: Alignment.center,
    radius: 1.0,
    colors: [
      AppColors.glowPurple,
      AppColors.glowPurple.withValues(alpha: .45),
      AppColors.glowPurple.withValues(alpha: .15),
      AppColors.glowPurple.withValues(alpha: .00),
    ],
    stops: [0.15, 0.4, 0.7, 1.0],
  );

  static final RadialGradient purpleAmbientLight = RadialGradient(
    center: Alignment.center,
    radius: 0.9,
    colors: [
      AppColors.primaryPurple,
      AppColors.hoverPurple,
      Color(0xFFC084FC),
      AppColors.primaryText,
    ],
    stops: [0.0, 0.35, 0.70, 1.0],
  );

  static final RadialGradient blueAmbientLight = RadialGradient(
    center: Alignment.center,
    radius: 0.8,
    colors: [
      AppColors.blue,
      Color(0xFF60A5FA),
      Color(0xFF93C5FD),
      AppColors.primaryText,
    ],
    stops: [0.0, 0.30, 0.70, 1.0],
  );

  static final RadialGradient pinkAmbientGlow = RadialGradient(
    center: Alignment.center,
    radius: 0.7,
    colors: [
      AppColors.pink,
      Color(0xFFF472B6),
      Color(0xFFF9A8D4),
      AppColors.primaryText,
    ],
    stops: [0.0, 0.40, 0.75, 1.0],
  );
  static final RadialGradient greenAmbientGlow = RadialGradient(
    center: Alignment.center,
    radius: 0.8,
    colors: [
      AppColors.success,
      Color(0xFF4ADE80),
      Color(0xFF86EFAC),
      AppColors.primaryText,
    ],
    stops: [0.0, 0.30, 0.70, 1.0],
  );

  static final SweepGradient progressRing = SweepGradient(
    colors: [
      AppColors.cyan,
      Color(0xFF22D3EE),
      Color(0xFFF9A8D4),
      AppColors.primaryText,
    ],
    stops: [0.0, 0.40, 0.75, 1.0],
  );
}
