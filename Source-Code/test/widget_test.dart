import 'package:flutter_test/flutter_test.dart';

import 'package:skill_flow/app.dart';

void main() {
  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Learning'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
