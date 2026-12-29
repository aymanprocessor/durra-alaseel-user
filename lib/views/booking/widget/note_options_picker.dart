import 'package:carbo/base/design_system/carbo_ds.dart';
import 'package:carbo/languages/strings.dart';
import 'package:carbo/views/booking/model/note_options_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// The booking notes as choices. Optional, and more than one can be picked.
class NoteOptionsPicker extends StatelessWidget {
  const NoteOptionsPicker({
    super.key,
    required this.options,
    required this.selectedIds,
    required this.onToggle,
  });

  final List<NoteOption> options;
  final List<int> selectedIds;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        splashColor: CarboColors.primary.withValues(alpha: 0.10),
        highlightColor: CarboColors.primary.withValues(alpha: 0.06),
        hoverColor: CarboColors.primary.withValues(alpha: 0.05),
        colorScheme: theme.colorScheme.copyWith(
          primary: CarboColors.primary,
          secondary: CarboColors.primary,
          secondaryContainer: CarboColors.primaryLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Strings.pickNotesHint.tr,
            style: CarboTypography.bodyMedium.copyWith(
              color: CarboColors.textSecondary,
            ),
          ),
          const SizedBox(height: CarboSpacing.x3),
          Wrap(
            spacing: CarboSpacing.x2,
            runSpacing: CarboSpacing.x1,
            children: options.map(_chip).toList(),
          ),
        ],
      ),
    );
  }

  Widget _chip(NoteOption option) {
    final selected = selectedIds.contains(option.id);

    return FilterChip(
      label: Text(option.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      labelStyle: CarboTypography.bodyMedium.copyWith(
        color: selected ? CarboColors.primary : CarboColors.textPrimary,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
      ),
      selected: selected,
      onSelected: (_) => onToggle(option.id),
      checkmarkColor: CarboColors.primary,
      backgroundColor: CarboColors.background,
      selectedColor: CarboColors.primaryLight,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      selectedShadowColor: Colors.transparent,
      elevation: 0,
      pressElevation: 0,
      side: BorderSide(
        color: selected ? CarboColors.primary : CarboColors.border,
      ),
      shape: RoundedRectangleBorder(borderRadius: CarboRadius.fullAll),
      padding: const EdgeInsets.symmetric(
        horizontal: CarboSpacing.x2,
        vertical: CarboSpacing.x2,
      ),
    );
  }
}
