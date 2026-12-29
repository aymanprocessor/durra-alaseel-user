import 'package:carbo/languages/app_translations.dart';
import 'package:carbo/models/datetime_validation_result.dart';
import 'package:carbo/views/booking/widget/delivery_hours_notice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

Future<void> _show(WidgetTester tester, Map<String, dynamic> data, String language) {
  return tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, __) => GetMaterialApp(
        translations: AppTranslations(),
        locale: Locale(language),
        home: Scaffold(
          body: DeliveryHoursNotice(
            validation: DateTimeValidationResult.fromJson({'data': data}),
          ),
        ),
      ),
    ),
  );
}

void main() {
  const twoPeriods = {
    'is_valid': false,
    'day_name': 'Saturday',
    'open_time': '05:00 PM',
    'close_time': '10:00 PM',
    'slots': [
      {'open_time': '09:00 AM', 'close_time': '12:00 PM'},
      {'open_time': '05:00 PM', 'close_time': '10:00 PM'},
    ],
  };

  testWidgets('shows every period of the day in Arabic', (tester) async {
    await _show(tester, twoPeriods, 'ar');

    expect(find.text('يسعدنا توصيل السيارة إليك في أوقات العمل'), findsOneWidget);
    expect(find.text('السبت:'), findsOneWidget);
    expect(find.text('09:00 AM - 12:00 PM'), findsOneWidget);
    expect(find.text('05:00 PM - 10:00 PM'), findsOneWidget);
  });

  testWidgets('keeps the English day name in English', (tester) async {
    await _show(tester, twoPeriods, 'en');

    expect(find.text('Saturday:'), findsOneWidget);
  });

  testWidgets('says when the branch is closed that day', (tester) async {
    await _show(tester, {'is_valid': false, 'day_name': 'Friday', 'slots': []}, 'ar');

    expect(find.text('يوم الجمعة إجازة، اختر يومًا آخر يناسبك'), findsOneWidget);
  });

  testWidgets('reads the single period older servers send', (tester) async {
    await _show(tester, {...twoPeriods}..remove('slots'), 'ar');

    expect(find.text('05:00 PM - 10:00 PM'), findsOneWidget);
    expect(find.text('09:00 AM - 12:00 PM'), findsNothing);
  });
}
