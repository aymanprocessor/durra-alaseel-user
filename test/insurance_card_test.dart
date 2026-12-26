import 'package:carbo/languages/app_translations.dart';
import 'package:carbo/views/booking/widget/insurance_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

Future<void> _show(WidgetTester tester, double deductible, String language) {
  return tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, __) => GetMaterialApp(
        translations: AppTranslations(),
        locale: Locale(language),
        home: Scaffold(
          body: InsuranceCard(deductible: deductible, currency: 'SAR'),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('shows the insurance and the most the customer pays', (tester) async {
    await _show(tester, 3000, 'ar');

    expect(find.text('تأمين شامل'), findsOneWidget);
    expect(find.textContaining('3,000\u00A0SAR شامل الضريبة'), findsOneWidget);
  });

  testWidgets('leaves the amount out when there is none', (tester) async {
    await _show(tester, 0, 'en');

    expect(find.text('Comprehensive Insurance'), findsOneWidget);
    expect(find.textContaining('SAR'), findsNothing);
  });
}
