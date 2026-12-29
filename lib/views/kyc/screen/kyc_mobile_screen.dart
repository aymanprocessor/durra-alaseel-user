part of 'kyc_screen.dart';

/// KYC Mobile Screen
/// 
/// Optimized layout for mobile devices
/// Full-width cards and vertical stacking
class KycMobileScreen extends GetView<KycController> {
  const KycMobileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        Strings.kycVerification,
      ),
      body: Obx(
        () => controller.isLoading && controller.identification == null
            ? _buildLoadingState()
            : _buildContent(),
      ),
      bottomNavigationBar: _buildSaveBar(),
    );
  }

  Widget _buildSaveBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(CarboSpacing.x4, CarboSpacing.x2, CarboSpacing.x4, CarboSpacing.x4),
        child: Obx(() {
          final enabled = controller.hasPendingChanges && !controller.isSaving;
          return AnimatedOpacity(
            duration: CarboDuration.normal,
            opacity: enabled || controller.isSaving ? 1 : 0.4,
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                gradient: CarboGradients.primary,
                borderRadius: CarboRadius.mdAll,
                boxShadow: enabled ? CarboShadow.primaryGlow : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: CarboRadius.mdAll,
                  onTap: enabled ? controller.saveAll : null,
                  child: Center(
                    child: controller.isSaving
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5, color: CarboColors.textOnPrimary),
                          )
                        : Text(Strings.save.tr, style: CarboTypography.buttonLabel),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(CustomColor.primary),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Dimensions.defaultHorizontalSize),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // National ID Card
          Obx(
            () => DocumentCard(
              title: Strings.nationalId,
              imageUrl: controller.identification?.getNationalIdFullUrl(),
              localImage: controller.selectedNationalIdImage,
              isLoading: controller.isUploadingNationalId,
              onUpload: () => _showImagePickerSheet(forNationalId: true),
              onClearSelection: () => controller.clearSelectedImage(forNationalId: true),
              onDelete: (controller.identification?.hasNationalId ?? false)
                  ? () => _showDeleteConfirmation(
                        forNationalId: true,
                        onConfirm: controller.deleteNationalIdImage,
                      )
                  : null,
            ),
          ),
          SizedBox(height: Dimensions.defaultHorizontalSize),

          // Driving License Card
          Obx(
            () => DocumentCard(
              title: Strings.drivingLicense,
              imageUrl: controller.identification?.getDrivingLicenseFullUrl(),
              localImage: controller.selectedDrivingLicenseImage,
              isLoading: controller.isUploadingDrivingLicense,
              onUpload: () => _showImagePickerSheet(forNationalId: false),
              onClearSelection: () => controller.clearSelectedImage(forNationalId: false),
              onDelete: (controller.identification?.hasDrivingLicense ?? false)
                  ? () => _showDeleteConfirmation(
                        forNationalId: false,
                        onConfirm: controller.deleteDrivingLicenseImage,
                      )
                  : null,
            ),
          ),
          SizedBox(height: Dimensions.defaultHorizontalSize),

          // Messages
          _buildMessages(),
          SizedBox(height: Dimensions.defaultHorizontalSize),
        ],
      ),
    );
  }

  Widget _buildMessages() {
    return Column(
      children: [
        Obx(
          () => controller.errorMessage != null
              ? _buildErrorMessage(controller.errorMessage ?? '')
              : SizedBox.shrink(),
        ),
        Obx(
          () => controller.successMessage != null
              ? _buildSuccessMessage(controller.successMessage ?? '')
              : SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildErrorMessage(String message) {
    return Container(
      padding: EdgeInsets.all(Dimensions.defaultHorizontalSize * 0.75),
      decoration: BoxDecoration(
        color: Colors.red[50],
        border: Border.all(color: Colors.red),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.error, color: Colors.red),
          SizedBox(width: Dimensions.defaultHorizontalSize * 0.5),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessMessage(String message) {
    return Container(
      padding: EdgeInsets.all(Dimensions.defaultHorizontalSize * 0.75),
      decoration: BoxDecoration(
        color: Colors.green[50],
        border: Border.all(color: Colors.green),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green),
          SizedBox(width: Dimensions.defaultHorizontalSize * 0.5),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }

  void _showImagePickerSheet({required bool forNationalId}) {
    final context = Get.context;
    if (context == null) return;
    
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Dimensions.radius * 1.5),
        ),
      ),
      builder: (context) => ImagePickerBottomSheet(
        onGalleryTap: () => controller.pickImageFromGallery(
          forNationalId: forNationalId,
        ),
        onCameraTap: () => controller.pickImageFromCamera(
          forNationalId: forNationalId,
        ),
      ),
    );
  }

  void _showDeleteConfirmation({
    required bool forNationalId,
    required VoidCallback onConfirm,
  }) {
    Get.dialog(
      Builder(builder: (dialogContext) => AlertDialog(
        title: Text(Strings.confirmDelete.tr),
        content: Text(
          forNationalId
              ? Strings.deleteNationalIdQuestion.tr
              : Strings.deleteDrivingLicenseQuestion.tr,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(Strings.cancel.tr, style: TextStyle(color: Colors.black)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text(Strings.delete.tr, style: TextStyle(color: Colors.white)),
          ),
        ],
      )),
    );
  }
}
