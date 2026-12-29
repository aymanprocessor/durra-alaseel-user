part of '../screen/update_profile_screen.dart';

class DeletePop extends GetView<UpdateProfileController> {
  const DeletePop({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: CarboColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(CarboRadius.xxl),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        CarboSpacing.x5,
        CarboSpacing.x3,
        CarboSpacing.x5,
        CarboSpacing.x6 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 4,
              margin: const EdgeInsets.only(bottom: CarboSpacing.x4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: CarboColors.border,
              ),
            ),
          ),
          const SizedBox(height: CarboSpacing.x2),
          TextWidget(
            Strings.delete,
            typographyStyle: TypographyStyle.titleMedium,
            fontWeight: FontWeight.w700,
            color: CarboColors.error,
          ),
          const SizedBox(height: CarboSpacing.x2),
          TextWidget(
            Strings.areYouSureDelete,
            typographyStyle: TypographyStyle.bodyMedium,
            color: CarboColors.textSecondary,
          ),
          const SizedBox(height: CarboSpacing.x6),
          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  title: Strings.cancel,
                  onPressed: () {
                    Get.close(1);
                  },
                  buttonColor: CarboColors.background,
                  borderColor: CarboColors.border,
                  borderWidth: 1,
                  buttonTextColor: CarboColors.textPrimary,
                ),
              ),
              const SizedBox(width: CarboSpacing.x3),
              Expanded(
                child: Obx(
                  () => PrimaryButton(
                    title: Strings.delete,
                    isLoading: Get.put(LoginController()).isLoading,
                    onPressed: () {
                      Get.put(LoginController()).deleteAccountProcess();
                    },
                    buttonColor: CarboColors.error,
                    borderColor: CarboColors.error,
                    buttonTextColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
