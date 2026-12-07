import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:student_entry_form/main.dart';

void main() {
  testWidgets('student registration form validates required details', (
    tester,
  ) async {
    await tester.pumpWidget(const StudentEntryApp());

    expect(find.text('Student registration'), findsOneWidget);
    expect(find.byKey(const Key('fullNameField')), findsOneWidget);
    expect(find.byKey(const Key('studentIdField')), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    expect(find.text('Enter the student full name'), findsOneWidget);
    expect(find.text('Enter the student ID'), findsOneWidget);
    expect(find.text('Enter the student email'), findsOneWidget);
    expect(find.text('Enter the student phone number'), findsOneWidget);
    expect(find.text('Select a program'), findsOneWidget);
    expect(find.text('Select a year level'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('emailField')));
    await tester.enterText(find.byKey(const Key('emailField')), 'not-an-email');
    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid email address'), findsOneWidget);
  });

  testWidgets('valid student details can be submitted', (tester) async {
    await tester.pumpWidget(const StudentEntryApp());

    await tester.enterText(
      find.byKey(const Key('fullNameField')),
      'Alex Morgan',
    );
    await tester.enterText(
      find.byKey(const Key('studentIdField')),
      '2026-00124',
    );
    await tester.enterText(
      find.byKey(const Key('emailField')),
      'alex@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('phoneField')),
      '+1 555 123 4567',
    );

    await tester.ensureVisible(find.byKey(const Key('programField')));
    await tester.tap(find.byKey(const Key('programField')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Computer Science').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('yearField')));
    await tester.tap(find.byKey(const Key('yearField')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2nd year').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pump();

    expect(
      find.text('Student details submitted successfully.'),
      findsOneWidget,
    );
  });
}
