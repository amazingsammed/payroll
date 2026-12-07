import 'package:eakac_payroll_flutter/features/ess/presentation/login_screen.dart';
import 'package:eakac_payroll_flutter/features/ess/presentation/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  test('formats Ghana cedi amounts safely', () {
    expect(money('1234.5'), contains('1,234.50'));
    expect(money(null), '—');
    expect(statusLabel('on_leave'), 'On Leave');
    expect(statusColor('posted'), const Color(0xFF047857));
  });

  testWidgets('employee can see the secure sign-in screen', (tester) async {
    await tester.pumpWidget(GetMaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.textContaining('DEMO ACCOUNTS'), findsOneWidget);
  });
}
