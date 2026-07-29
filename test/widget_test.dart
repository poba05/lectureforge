import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lectureforge/Screens/authscreen.dart';
import 'package:lectureforge/Screens/landingpage.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  testWidgets('shows the onboarding icon container', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Landingpage()));

    expect(find.byIcon(LucideIcons.mic), findsOneWidget);
  });

  testWidgets('renders divider lines on the auth screen', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Authscreen()));
    await tester.pumpAndSettle();

    final dividers = tester.widgetList<Divider>(find.byType(Divider));
    expect(dividers, hasLength(2));

    final firstDividerBox = tester.renderObject<RenderBox>(
      find.byType(Divider).first,
    );
    expect(firstDividerBox.size.width, greaterThan(0));
  });
}
