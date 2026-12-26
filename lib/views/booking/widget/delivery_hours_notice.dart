import 'package:carbo/base/design_system/carbo_ds.dart';
import 'package:carbo/languages/strings.dart';
import 'package:carbo/models/datetime_validation_result.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Tells the customer when delivery is available on the picked day.
class DeliveryHoursNotice extends StatelessWidget {
  const DeliveryHoursNotice({super.key, required this.validation});

  final DateTimeValidationResult validation;

  @override
  Widget build(BuildContext context) {
    final day = validation.dayName.tr;
    final style = CarboTypography.labelMedium.copyWith(
      color: CarboColors.textPrimary,
      height: 1.6,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: CarboSpacing.x3,
        vertical: CarboSpacing.x2,
      ),
      decoration: BoxDecoration(
        color: CarboColors.infoBg,
        borderRadius: CarboRadius.mdAll,
      ),
      child: Row(
        children: [
          const Icon(Icons.schedule, size: 16, color: CarboColors.info),
          const SizedBox(width: CarboSpacing.x2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Strings.deliveryInWorkingHours.tr,
                  style: style.copyWith(
                    color: CarboColors.info,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (validation.slots.isEmpty)
                  Text(
                    Strings.branchClosedOn.trParams({'day': day}),
                    style: style,
                  )
                else ...[
                  Text('$day:', style: style),
                  for (final slot in validation.slots)
                    Text(
                      '${slot.openTime} - ${slot.closeTime}',
                      textDirection: TextDirection.ltr,
                      style: style,
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
