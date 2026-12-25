import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl_phone_field_ce/intl_phone_field.dart';
import 'package:intl_phone_field_ce/phone_number.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('custom validator runs when length check passes', (tester) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(_app(Form(
      key: formKey,
      child: IntlPhoneField(
        initialCountryCode: 'PK',
        initialValue: '3001234567',
        validator: (phone) => phone!.number.startsWith('300') ? 'Blocked' : null,
      ),
    )));
    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Blocked'), findsOneWidget);
  });

  testWidgets('wrong length shows invalidNumberMessage', (tester) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(_app(Form(
      key: formKey,
      child: const IntlPhoneField(
        initialCountryCode: 'PK',
        initialValue: '300',
        invalidNumberMessage: 'Too short',
      ),
    )));
    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Too short'), findsOneWidget);
  });

  testWidgets('non numeric input is invalid', (tester) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(_app(Form(
      key: formKey,
      child: const IntlPhoneField(
        initialCountryCode: 'PK',
        initialValue: '30012abcde',
        invalidNumberMessage: 'Invalid',
      ),
    )));
    expect(formKey.currentState!.validate(), isFalse);
  });

  testWidgets('changing country calls onChanged with the new code', (tester) async {
    PhoneNumber? last;
    await tester.pumpWidget(_app(IntlPhoneField(
      initialCountryCode: 'US',
      onChanged: (p) => last = p,
    )));
    await tester.enterText(find.byType(TextField), '2015550123');
    expect(last?.countryCode, '+1');

    await tester.tap(find.text('+1'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Pakistan');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pakistan').last);
    await tester.pumpAndSettle();

    expect(last?.countryCode, '+92');
    expect(last?.number, '2015550123');
  });

  testWidgets('flagSize changes the emoji size', (tester) async {
    await tester.pumpWidget(_app(const IntlPhoneField(
      initialCountryCode: 'PK',
      flagSize: 30,
    )));
    final flag = tester.widget<Text>(find.text('🇵🇰'));
    expect(flag.style!.fontSize, 30);
  });

  test('+44 numbers resolve to the right country', () {
    expect(PhoneNumber.getCountry('+447700900123').code, 'GB');
    expect(PhoneNumber.getCountry('+441534123456').code, 'JE');
    expect(PhoneNumber.getCountry('+441624123456').code, 'IM');
  });
}
