import 'package:get/get.dart';

/// A booking note the customer can pick, managed in the admin panel.
class NoteOption {
  final int id;
  final String nameAr;
  final String nameEn;

  const NoteOption({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  /// The name in the app's language.
  String get name => Get.locale?.languageCode == 'ar' ? nameAr : nameEn;

  factory NoteOption.fromJson(Map<String, dynamic> json) => NoteOption(
    id: json['id'] ?? 0,
    nameAr: json['name_ar'] ?? '',
    nameEn: json['name_en'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name_ar': nameAr,
    'name_en': nameEn,
  };

  static List<NoteOption> listFromJson(dynamic json) => json is List
      ? json
            .whereType<Map<String, dynamic>>()
            .map(NoteOption.fromJson)
            .toList()
      : [];
}

class NoteOptionsModel {
  final List<NoteOption> noteOptions;

  const NoteOptionsModel({required this.noteOptions});

  factory NoteOptionsModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return NoteOptionsModel(
      noteOptions: NoteOption.listFromJson(
        data is Map ? data['note_options'] : null,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'data': {'note_options': noteOptions.map((e) => e.toJson()).toList()},
  };
}
