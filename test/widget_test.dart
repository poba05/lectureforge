import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lectureforge/Screens/landingpage.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  testWidgets('shows the onboarding icon container', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Landingpage()));

    expect(find.byIcon(LucideIcons.mic), findsOneWidget);
  });
}
