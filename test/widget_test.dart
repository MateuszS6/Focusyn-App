import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focusyn_app/pages/signin_page.dart';

void main() {
  testWidgets('Sign-in hides the password until tapped', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SigninPage()));

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);

    final password = find.widgetWithText(TextField, 'Password');
    expect(tester.widget<TextField>(password).obscureText, isTrue);

    final toggle = find.descendant(
      of: password,
      matching: find.byType(IconButton),
    );
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pump();

    expect(tester.widget<TextField>(password).obscureText, isFalse);
  });
}
