import 'dart:io';
import 'package:flutter/material.dart';
import 'package:carbo/base/design_system/carbo_ds.dart';
import 'package:carbo/base/utils/basic_import.dart';

class DocumentCard extends StatelessWidget {
  final String title;
  final String? imageUrl;
  final File? localImage;
  final VoidCallback onUpload;
  final VoidCallback? onDelete;
  final VoidCallback? onClearSelection;
  final bool isLoading;

  const DocumentCard({
    Key? key,
    required this.title,
    this.imageUrl,
    this.localImage,
    required this.onUpload,
    this.onDelete,
    this.onClearSelection,
    this.isLoading = false,
  }) : super(key: key);

  bool get _hasBackendImage => imageUrl != null && imageUrl!.trim().isNotEmpty;
  bool get _hasLocalImage => localImage != null;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: CarboSpacing.cardPadding,
      decoration: BoxDecoration(
        color: CarboColors.surface,
        borderRadius: CarboRadius.lgAll,
        boxShadow: CarboShadow.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title.tr, style: CarboTypography.titleMedium)),
              _buildStatusChip(),
            ],
          ),
          const SizedBox(height: CarboSpacing.x3),
          _buildPreview(),
        ],
      ),
    );
  }

  Widget _buildStatusChip() {
    if (!_hasLocalImage && !_hasBackendImage) return const SizedBox.shrink();
    final isPending = _hasLocalImage;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: CarboSpacing.x2, vertical: CarboSpacing.x1),
      decoration: BoxDecoration(
        color: isPending ? CarboColors.warningBg : CarboColors.successBg,
        borderRadius: CarboRadius.fullAll,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPending ? Icons.schedule_rounded : Icons.check_circle_rounded,
            size: 14,
            color: isPending ? CarboColors.warning : CarboColors.success,
          ),
          const SizedBox(width: CarboSpacing.x1),
          Text(
            (isPending ? Strings.notSaved : Strings.uploaded).tr,
            style: CarboTypography.labelSmall.copyWith(
              color: isPending ? CarboColors.warning : CarboColors.success,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreview() {
    final hasImage = _hasLocalImage || _hasBackendImage;
    return AspectRatio(
      aspectRatio: 1.6,
      child: Material(
        color: hasImage ? CarboColors.background : CarboColors.primaryLight,
        borderRadius: CarboRadius.mdAll,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isLoading ? null : onUpload,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (_hasLocalImage)
                Image.file(localImage!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _buildError())
              else if (_hasBackendImage)
                Image.network(
                  imageUrl!,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) => progress == null
                      ? child
                      : const Center(child: CircularProgressIndicator(color: CarboColors.primary)),
                  errorBuilder: (_, __, ___) => _buildError(),
                )
              else
                _buildEmptyPlaceholder(),
              if (hasImage) _buildChangeHint(),
              if (hasImage) _buildCornerAction(),
              if (isLoading)
                Container(
                  color: CarboColors.textPrimary.withValues(alpha: 0.4),
                  child: const Center(child: CircularProgressIndicator(color: CarboColors.textOnPrimary)),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyPlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(CarboSpacing.x3),
          decoration: const BoxDecoration(color: CarboColors.surface, shape: BoxShape.circle),
          child: const Icon(Icons.add_a_photo_rounded, color: CarboColors.primary, size: 28),
        ),
        const SizedBox(height: CarboSpacing.x2),
        Text(Strings.tapToAddPhoto.tr, style: CarboTypography.bodyMedium.copyWith(color: CarboColors.primary)),
      ],
    );
  }

  Widget _buildError() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.broken_image_outlined, size: 40, color: CarboColors.textDisabled),
        const SizedBox(height: CarboSpacing.x2),
        Text(Strings.failedToLoadImage.tr, style: CarboTypography.bodySmall.copyWith(color: CarboColors.textSecondary)),
      ],
    );
  }

  Widget _buildChangeHint() {
    return PositionedDirectional(
      bottom: CarboSpacing.x2,
      start: CarboSpacing.x2,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: CarboSpacing.x3, vertical: CarboSpacing.x1),
        decoration: BoxDecoration(
          color: CarboColors.textPrimary.withValues(alpha: 0.6),
          borderRadius: CarboRadius.fullAll,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.photo_camera_rounded, size: 14, color: CarboColors.textOnPrimary),
            const SizedBox(width: CarboSpacing.x1),
            Text(Strings.tapToChange.tr, style: CarboTypography.labelSmall.copyWith(color: CarboColors.textOnPrimary)),
          ],
        ),
      ),
    );
  }

  Widget _buildCornerAction() {
    final VoidCallback? action = _hasLocalImage ? onClearSelection : onDelete;
    if (action == null) return const SizedBox.shrink();
    return PositionedDirectional(
      top: CarboSpacing.x2,
      end: CarboSpacing.x2,
      child: Material(
        color: CarboColors.surface,
        shape: const CircleBorder(),
        elevation: 2,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: isLoading ? null : action,
          child: Padding(
            padding: const EdgeInsets.all(CarboSpacing.x2),
            child: Icon(
              _hasLocalImage ? Icons.close_rounded : Icons.delete_outline_rounded,
              size: 20,
              color: _hasLocalImage ? CarboColors.textPrimary : CarboColors.error,
            ),
          ),
        ),
      ),
    );
  }
}
