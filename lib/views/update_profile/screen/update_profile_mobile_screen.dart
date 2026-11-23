part of 'update_profile_screen.dart';

class UpdateProfileMobileScreen extends GetView<UpdateProfileController> {
  const UpdateProfileMobileScreen({super.key});

  static const double _heroHeight = 220.0;
  static const double _avatarRadius = 52.0;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: CarboColors.background,
        extendBodyBehindAppBar: true,
        appBar: _buildTransparentAppBar(context),
        bottomNavigationBar: controller.isUpdateLoading
            ? const Loader()
            : (controller.isLoading ? null : _buttonWidget(context)),
        // Always render the full body so Hero always plays
        body: _bodyWidget(context),
      ),
    );
  }

  PreferredSizeWidget _buildTransparentAppBar(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsetsDirectional.only(start: CarboSpacing.x4),
        child: Center(
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: CarboRadius.mdAll,
                border: Border.all(
                  color: Colors.white.withOpacity(0.35),
                  width: 1,
                ),
              ),
              child: Icon(
                isRtl
                    ? Icons.arrow_forward_ios_rounded
                    : Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ),
      ),
      actions: const [
        Padding(
          padding: EdgeInsetsDirectional.only(end: CarboSpacing.x4),
          child: Center(
            child: DeleteButton(),
          ),
        ),
      ],
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: _heroHeader(context)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            CarboSpacing.x5,
            _avatarRadius + CarboSpacing.x4,
            CarboSpacing.x5,
            CarboSpacing.x6,
          ),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _sectionLabel(Strings.personalInformation.tr),
              const SizedBox(height: CarboSpacing.x3),
              // Swap form card ↔ skeleton based on loading state
              Obx(() => controller.isLoading
                  ? const _FormSkeleton()
                  : _formCard(context)),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _heroHeader(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Hero(
          tag: 'profile_hero_banner',
          child: Container(
            height: _heroHeight,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: CarboGradients.primaryVertical,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(CarboRadius.xxl),
                bottomRight: Radius.circular(CarboRadius.xxl),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -30,
                  right: -30,
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.07),
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 40,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.05),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 50,
                  left: -20,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.06),
                    ),
                  ),
                ),
                Positioned(
                  bottom: _avatarRadius + 22,
                  left: CarboSpacing.x4,
                  right: CarboSpacing.x4,
                  child: Column(
                    children: [
                      Text(
                        Strings.editProfile.tr,
                        textAlign: TextAlign.center,
                        style: CarboTypography.headlineMedium.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        Strings.updatePersonalInformation.tr,
                        textAlign: TextAlign.center,
                        style: CarboTypography.bodySmall.copyWith(
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: -_avatarRadius,
          child: Hero(
            tag: 'profile_avatar',
            child: ProfileImagePicker(radius: _avatarRadius),
          ),
        ),
      ],
    );
  }

  Widget _sectionLabel(String label) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: CarboColors.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: CarboTypography.titleMedium.copyWith(
            color: CarboColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _formCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(CarboSpacing.x5),
      decoration: BoxDecoration(
        color: CarboColors.surface,
        borderRadius: CarboRadius.lgAll,
        boxShadow: CarboShadow.card,
        border: Border.all(
          color: CarboColors.borderLight,
          width: 1,
        ),
      ),
      child: ProfileInputWidget(),
    );
  }

  Widget _buttonWidget(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        CarboSpacing.x5,
        CarboSpacing.x3,
        CarboSpacing.x5,
        CarboSpacing.x5 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: CarboColors.surface,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Obx(
        () => PrimaryButton(
          title: Strings.update,
          disable: false,
          isLoading: controller.isUpdateLoading,
          onPressed: () {
            controller.updateProfile();
          },
        ),
      ),
    );
  }
}

// ── Pulsing skeleton shown while the API loads ────────────────────────────────
class _FormSkeleton extends StatefulWidget {
  const _FormSkeleton();

  @override
  State<_FormSkeleton> createState() => _FormSkeletonState();
}

class _FormSkeletonState extends State<_FormSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _anim;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _fade = Tween<double>(begin: 0.35, end: 0.9).animate(
      CurvedAnimation(parent: _anim, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: Container(
        padding: const EdgeInsets.all(CarboSpacing.x5),
        decoration: BoxDecoration(
          color: CarboColors.surface,
          borderRadius: CarboRadius.lgAll,
          boxShadow: CarboShadow.card,
          border: Border.all(
            color: CarboColors.borderLight,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row: first name + last name
            Row(
              children: [
                Expanded(child: _bar(height: 52)),
                const SizedBox(width: CarboSpacing.x3),
                Expanded(child: _bar(height: 52)),
              ],
            ),
            const SizedBox(height: CarboSpacing.x4),
            _bar(height: 52), // country
            const SizedBox(height: CarboSpacing.x4),
            _bar(height: 52), // phone
            const SizedBox(height: CarboSpacing.x4),
            Row(
              children: [
                Expanded(child: _bar(height: 52)), // address
                const SizedBox(width: CarboSpacing.x3),
                Expanded(child: _bar(height: 52)), // city
              ],
            ),
            const SizedBox(height: CarboSpacing.x4),
            Row(
              children: [
                Expanded(child: _bar(height: 52)), // state
                const SizedBox(width: CarboSpacing.x3),
                Expanded(child: _bar(height: 52)), // zip
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bar({double height = 16, double? width}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: CarboColors.shimmerBase,
        borderRadius: CarboRadius.mdAll,
      ),
    );
  }
}
