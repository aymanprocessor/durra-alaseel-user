/// One working period of a branch, e.g. 09:00 AM - 12:00 PM.
typedef WorkingSlot = ({String openTime, String closeTime});

class DateTimeValidationResult {
  final bool isValid;
  final String dayName;
  final String openTime;
  final String closeTime;

  /// Every working period on the picked day; empty when the branch is closed.
  final List<WorkingSlot> slots;
  final String pickupDate;
  final String pickupTime;

  const DateTimeValidationResult({
    required this.isValid,
    required this.dayName,
    required this.openTime,
    required this.closeTime,
    required this.slots,
    required this.pickupDate,
    required this.pickupTime,
  });

  factory DateTimeValidationResult.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final openTime = data['open_time'] as String? ?? '';
    final closeTime = data['close_time'] as String? ?? '';
    final slots = data['slots'];
    return DateTimeValidationResult(
      isValid: data['is_valid'] as bool? ?? false,
      dayName: data['day_name'] as String? ?? '',
      openTime: openTime,
      closeTime: closeTime,
      slots: slots is List
          ? [
              for (final slot in slots.whereType<Map>())
                (
                  openTime: '${slot['open_time'] ?? ''}',
                  closeTime: '${slot['close_time'] ?? ''}',
                ),
            ]
          // Older servers send a single period.
          : [
              if (openTime.isNotEmpty)
                (openTime: openTime, closeTime: closeTime),
            ],
      pickupDate: data['pickup_date'] as String? ?? '',
      pickupTime: data['pickup_time'] as String? ?? '',
    );
  }
}
