import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab5_flutter/main.dart';

void main() {
  group('Unit tests', () {
    test('Email validation test', () {
      expect(validateEmail('student@tntu.edu.ua'), true);
      expect(validateEmail('student'), false);
    });

    test('Password validation test', () {
      expect(validatePassword('123456'), true);
      expect(validatePassword('12345'), false);
    });

    test('Square calculation test', () {
      expect(calculateSquare(5), 25);
    });
  });

  testWidgets('Widget test - login flow', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byKey(const Key('emailField')), 'student@tntu.edu.ua');
    await tester.enterText(find.byKey(const Key('passwordField')), '123456');
    await tester.tap(find.byKey(const Key('loginButton')));
    
    await tester.pumpAndSettle();

    expect(find.text('Calculator - Lab 5'), findsOneWidget);
  });
}
