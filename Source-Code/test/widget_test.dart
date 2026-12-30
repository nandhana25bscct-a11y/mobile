import 'package:flutter_test/flutter_test.dart';

import 'package:skill_flow/app.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    expect(find.text('SkillFlow'), findsOneWidget);
    expect(find.byIcon(Icons.school_rounded), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1900));
    expect(find.text('Welcome to SkillFlow'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pump();
    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Learning'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.colorScheme.primary, const Color(0xFF1565C0));
    expect(materialApp.theme?.colorScheme.onPrimary, const Color(0xFFFFFFFF));
    expect(materialApp.theme?.colorScheme.brightness, Brightness.light);
  });
}
