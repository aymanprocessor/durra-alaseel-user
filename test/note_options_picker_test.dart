import 'package:carbo/languages/app_translations.dart';
import 'package:carbo/views/booking/model/note_options_model.dart';
import 'package:carbo/views/booking/widget/note_options_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

final _options = NoteOptionsModel.fromJson({
  'data': {
    'note_options': [
      {'id': 1, 'name': 'x', 'name_ar': 'مقعد للأطفال', 'name_en': 'Child seat'},
      {'id': 3, 'name': 'x', 'name_ar': 'سيارة نظيفة', 'name_en': 'Clean car'},
    ],
  },
}).noteOptions;

Future<void> _show(WidgetTester tester, String language, RxList<int> picked) {
  return tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, __) => GetMaterialApp(
        translations: AppTranslations(),
        locale: Locale(language),
        home: Scaffold(
          body: Obx(
            () => NoteOptionsPicker(
              options: _options,
              selectedIds: picked.toList(),
              onToggle: (id) =>
                  picked.contains(id) ? picked.remove(id) : picked.add(id),
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('picks several notes, and a second tap clears one', (tester) async {
    final picked = <int>[].obs;
    await _show(tester, 'ar', picked);

    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text('مقعد للأطفال'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('سيارة نظيفة'));
    await tester.pumpAndSettle();
    expect(picked, [1, 3]);

    await tester.tap(find.text('مقعد للأطفال'));
    await tester.pumpAndSettle();
    expect(picked, [3]);
  });

  testWidgets('shows the names in the app language', (tester) async {
    await _show(tester, 'en', <int>[].obs);

    expect(find.text('Child seat'), findsOneWidget);
    expect(find.text('مقعد للأطفال'), findsNothing);
  });

  test('a server without the list gives no notes', () {
    expect(NoteOptionsModel.fromJson({'data': []}).noteOptions, isEmpty);
    expect(NoteOption.listFromJson(null), isEmpty);
  });
}
