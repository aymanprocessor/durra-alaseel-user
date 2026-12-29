import 'package:carbo/base/design_system/carbo_ds.dart';
import 'package:carbo/languages/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show NumberFormat;

/// The comprehensive insurance every booking comes with, and the most the customer pays in an accident.
class InsuranceCard extends StatelessWidget {
  const InsuranceCard({
    super.key,
    required this.deductible,
    required this.currency,
  });

  final double deductible;
  final String currency;

  /// Shared with the booking preview. Always returns a complete sentence
  /// whether the amount is shown or hidden from the admin panel.
  static String deductibleText(double deductible, String currency) {
    if (deductible <= 0) {
      return Strings.insuranceDeductibleNoteNoAmount.tr;
    }
    final amount = NumberFormat('#,##0.##', 'en').format(deductible);
    // The no-break space keeps the amount and the currency on one line.
    return Strings.insuranceDeductibleNote.trParams({
      'amount': '$amount\u00A0$currency',
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(CarboSpacing.x4),
      decoration: BoxDecoration(
        color: CarboColors.surface,
        borderRadius: CarboRadius.lgAll,
        boxShadow: CarboShadow.card,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: CarboColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.verified_user_outlined,
              size: 16,
              color: CarboColors.primary,
            ),
          ),
          const SizedBox(width: CarboSpacing.x2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Strings.comprehensiveInsurance.tr,
                  style: CarboTypography.titleMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: CarboSpacing.x1),
                Text(
                  deductibleText(deductible, currency),
                  style: CarboTypography.bodyMedium.copyWith(height: 1.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
