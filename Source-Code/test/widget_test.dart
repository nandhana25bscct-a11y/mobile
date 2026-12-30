import 'package:flutter_test/flutter_test.dart';

import 'package:skill_flow/app.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skill_flow/screens/course_details_screen.dart';
import 'package:skill_flow/screens/training_centres_screen.dart';
import 'package:skill_flow/screens/explore_screen.dart';
import 'package:skill_flow/screens/course_comparison_screen.dart';
import 'package:skill_flow/screens/saved_screen.dart';
import 'package:skill_flow/services/favourite_store.dart';
import 'package:skill_flow/screens/enrollment_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  SharedPreferences.setMockInitialValues({});

  testWidgets('Enrollment form validates and confirms enrollment', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: EnrollmentScreen(
          courseTitle: 'Flutter App Development',
          fees: '\$149',
        ),
      ),
    );

    expect(find.text('Enroll in Course'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('enrollmentNameField')),
      'Alex Learner',
    );
    await tester.enterText(
      find.byKey(const Key('enrollmentEmailField')),
      'alex@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('enrollmentPhoneField')),
      '5551234567',
    );
    await tester.tap(find.byKey(const Key('submitEnrollmentButton')));
    await tester.pumpAndSettle();

    expect(find.text('Enrollment confirmed'), findsOneWidget);
  });

  testWidgets('Heart button saves and removes a course locally', (
    tester,
  ) async {
    await FavouriteStore.instance.toggle('Flutter App Development');
    await tester.pump();

    await tester.pumpWidget(const MaterialApp(home: SavedScreen()));
    await tester.pump();
    expect(find.text('Flutter App Development'), findsOneWidget);

    await tester.tap(find.byKey(const Key('remove_Flutter App Development')));
    await tester.pump();
    expect(find.text('No favourite courses yet'), findsOneWidget);
  });
  testWidgets('Course comparison shows fees duration and timings', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CourseComparisonScreen()));

    expect(find.byKey(const Key('courseComparisonTable')), findsOneWidget);
    expect(find.text('Fees'), findsOneWidget);
    expect(find.text('Duration'), findsOneWidget);
    expect(find.text('Timings'), findsOneWidget);
    expect(find.text('\$149'), findsOneWidget);
    expect(find.text('Mon & Wed · 6 PM'), findsOneWidget);
  });
  testWidgets('Course filters open and can apply a location and budget', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ExploreScreen()));

    await tester.tap(find.byKey(const Key('courseFilterButton')));
    await tester.pumpAndSettle();
    expect(find.text('Course Filters'), findsOneWidget);
    expect(find.byKey(const Key('filterLocationOnline')), findsOneWidget);
    expect(find.byKey(const Key('filterBudgetUnder100')), findsOneWidget);

    await tester.tap(find.byKey(const Key('filterLocationOnline')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('filterBudgetUnder100')));
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('applyCourseFilters')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('applyCourseFilters')));
    await tester.pumpAndSettle();

    expect(find.text('Course Filters'), findsNothing);
  });
  testWidgets('Training centres list shows nearby and online options', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: TrainingCentresScreen()));

    expect(find.text('Nearby'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);
    expect(find.text('SkillHub Academy'), findsOneWidget);
    expect(find.text('Student review'), findsWidgets);
    expect(find.textContaining('Great instructors'), findsOneWidget);
    expect(find.text('+1 555 0101'), findsOneWidget);
    expect(find.text('hello@skillhub.edu'), findsOneWidget);
    expect(find.text('24 Market Street, Downtown'), findsOneWidget);
    expect(
      find.byKey(const Key('view_location_SkillHub Academy')),
      findsOneWidget,
    );

    await tester.tap(find.text('Online'));
    await tester.pump();
    expect(find.text('SkillFlow Online'), findsOneWidget);
  });
  testWidgets('Course details shows fees duration and eligibility', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CourseDetailsScreen(
          title: 'Flutter App Development',
          category: 'Development',
          icon: Icons.phone_android,
          fees: '\$149',
          duration: '12 lessons',
          eligibility: 'Beginners',
        ),
      ),
    );

    expect(find.text('Flutter App Development'), findsOneWidget);
    expect(find.text('Fees'), findsOneWidget);
    expect(find.text('\$149'), findsOneWidget);
    expect(find.text('Duration'), findsOneWidget);
    expect(find.text('12 lessons'), findsOneWidget);
    expect(find.text('Eligibility'), findsOneWidget);
    expect(find.text('Beginners'), findsOneWidget);
    expect(find.byKey(const Key('enrollButton')), findsOneWidget);
  });
  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    expect(find.text('SkillFlow'), findsOneWidget);
    expect(find.byIcon(Icons.school_rounded), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to SkillFlow'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.text('Join SkillFlow'), findsOneWidget);
    expect(find.byKey(const Key('nameField')), findsOneWidget);
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('phoneField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);

    await tester.enterText(find.byKey(const Key('nameField')), 'Alex Learner');
    await tester.enterText(
      find.byKey(const Key('emailField')),
      'alex@example.com',
    );
    await tester.enterText(find.byKey(const Key('phoneField')), '5551234567');
    await tester.enterText(
      find.byKey(const Key('passwordField')),
      'password123',
    );
    await tester.tap(find.byKey(const Key('createAccountButton')));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Featured Courses'), findsOneWidget);
    expect(find.byKey(const Key('homeSearchField')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('homeSearchField')), 'Data');
    await tester.pump();
    expect(find.text('Data Analytics'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pump();
    expect(find.byKey(const Key('courseSearchField')), findsOneWidget);
    expect(find.byKey(const Key('skillCategoryGrid')), findsOneWidget);
    expect(find.text('Development'), findsOneWidget);
    expect(find.text('Design'), findsOneWidget);
    expect(find.text('Business'), findsOneWidget);
    expect(find.text('Data'), findsOneWidget);
    expect(find.text('Marketing'), findsOneWidget);
    expect(find.text('Personal Growth'), findsOneWidget);

    await tester.tap(find.text('Saved'));
    await tester.pump();
    expect(find.text('No favourite courses yet'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pump();
    expect(find.text('Alex Learner'), findsWidgets);
    expect(find.text('alex@example.com'), findsWidgets);
    expect(find.text('5551234567'), findsWidgets);

    await tester.drag(find.byType(Scrollable).last, const Offset(0, -600));
    await tester.pump();
    expect(find.byKey(const Key('logoutButton')), findsOneWidget);

    await tester.tap(find.byKey(const Key('logoutButton')));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.text('Welcome to SkillFlow'), findsOneWidget);

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.colorScheme.primary, const Color(0xFF1565C0));
    expect(materialApp.theme?.colorScheme.onPrimary, const Color(0xFFFFFFFF));
    expect(materialApp.theme?.colorScheme.brightness, Brightness.light);
  });

  testWidgets('Login page validates and opens the app', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byKey(const Key('loginEmailField')), findsOneWidget);
    expect(find.byKey(const Key('loginPasswordField')), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('loginEmailField')),
      'alex@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('loginPasswordField')),
      'password123',
    );
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Good morning'), findsOneWidget);
  });

  testWidgets('Forgot password page validates email', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pump();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('forgotPasswordButton')));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Reset your password'), findsOneWidget);
    expect(find.byKey(const Key('forgotEmailField')), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('forgotEmailField')),
      'alex@example.com',
    );
    await tester.tap(find.byKey(const Key('resetPasswordButton')));
    await tester.pump();

    expect(find.text('Password reset instructions sent'), findsOneWidget);
  });
}
