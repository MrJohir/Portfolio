import 'package:flutter/material.dart';
import 'package:portfolio/core/common/widgets/brand_icons.dart';
import 'package:portfolio/core/common/widgets/buttons.dart';
import 'package:portfolio/core/common/widgets/network_image.dart';
import 'package:portfolio/core/services/platform_service.dart';
import 'package:portfolio/core/services/scroll_service.dart';
import 'package:portfolio/core/utils/constants/app_colors.dart';
import 'package:portfolio/core/utils/constants/app_images.dart';
import 'package:portfolio/core/utils/constants/app_strings.dart';
import 'package:portfolio/core/utils/helpers/url_launcher_helper.dart';
import 'package:portfolio/core/utils/responsive/responsive.dart';
import 'package:portfolio/core/utils/theme/app_text_styles.dart';

/// Clean hero: name, role, bio, CTAs, stats (left) + profile (right)
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return ResponsiveContainer(
      padding: Responsive.sectionPadding(context),
      child: isDesktop
          ? _buildDesktopLayout(context)
          : _buildMobileLayout(context),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 6, child: _buildContent()),
        const SizedBox(width: 48),
        Expanded(flex: 5, child: _buildVisual(context)),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildContent(),
        const SizedBox(height: 40),
        _buildVisual(context),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.heroGreeting,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          AppStrings.heroTitle,
          style: AppTextStyles.heroTitle.copyWith(fontSize: 40),
        ),
        const SizedBox(height: 10),
        Text(
          AppStrings.heroRole.toUpperCase(),
          style: AppTextStyles.label.copyWith(
            color: AppColors.primary,
            letterSpacing: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            AppStrings.heroSubtitle,
            style: AppTextStyles.body.copyWith(fontSize: 16, height: 1.65),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            PrimaryButton(
              text: AppStrings.viewMyWork,
              showArrow: true,
              onPressed: () => ScrollService.instance.scrollToProjects(),
            ),
            SmallButton(
              text: AppStrings.donwloadCV,
              icon: Icons.download,
              onPressed: downloadCV,
            ),
          ],
        ),
        const SizedBox(height: 28),
        Text(AppStrings.findMeOn, style: AppTextStyles.label),
        const SizedBox(height: 12),
        Row(
          children: [
            _SocialIcon(
              tooltip: 'Email',
              onTap: () =>
                  UrlLauncherHelper.launchEmail(AppStrings.emailAddress),
              iconBuilder: (color) =>
                  Icon(Icons.email_outlined, size: 22, color: color),
            ),
            const SizedBox(width: 10),
            _SocialIcon(
              tooltip: 'LinkedIn',
              onTap: () =>
                  UrlLauncherHelper.launchLinkedIn(AppStrings.linkedinUrl),
              iconBuilder: (color) => LinkedinIcon(size: 18, color: color),
            ),
            const SizedBox(width: 10),
            _SocialIcon(
              tooltip: 'WhatsApp',
              onTap: () => UrlLauncherHelper.launchWhatsApp('+8801751228824'),
              iconBuilder: (color) => WhatsappIcon(size: 18, color: color),
            ),
            const SizedBox(width: 10),
            _SocialIcon(
              tooltip: 'GitHub',
              onTap: () => UrlLauncherHelper.launchGitHub('MrJohir'),
              iconBuilder: (color) => GithubIcon(size: 18, color: color),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVisual(BuildContext context) {
    final height = Responsive.value<double>(
      context: context,
      mobile: 320,
      tablet: 360,
      desktop: 400,
    );

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Stats on the left — same total height as image
          Expanded(
            flex: 4,
            child: Column(
              children: const [
                Expanded(
                  child: _StatCard(
                    value: AppStrings.appsPublished,
                    label: AppStrings.appsPublishedLabel,
                  ),
                ),
                SizedBox(height: 12),
                Expanded(
                  child: _StatCard(
                    value: AppStrings.yearsExperience,
                    label: AppStrings.yearsExperienceLabel,
                  ),
                ),
                SizedBox(height: 12),
                Expanded(
                  child: _StatCard(
                    value: AppStrings.completedApps,
                    label: AppStrings.completedAppsLabel,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Profile image on the right — matches stats column height
          Expanded(
            flex: 5,
            child: Container(
              decoration: BoxDecoration(
                // color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                // border: Border.all(color: AppColors.borderLight),
                boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      // blurRadius: 2,
                      offset: const Offset(5, 5),
                    ),
                  ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox.expand(
                  child: AppNetworkImage(
                    imageUrl: AppImages.profile,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            // blurRadius: 50,
            offset: const Offset(5, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: AppTextStyles.cardTitle.copyWith(
              color: AppColors.primary,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.small),
        ],
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  const _SocialIcon({
    required this.iconBuilder,
    required this.onTap,
    required this.tooltip,
  });

  final Widget Function(Color color) iconBuilder;
  final VoidCallback onTap;
  final String tooltip;

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = _hovered ? AppColors.primary : AppColors.textSecondary;

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _hovered
                    ? AppColors.primary.withValues(alpha: 0.4)
                    : AppColors.borderLight,
              ),
              //   border: Border.all(
          //   color: _isHovered
          //       ? AppColors.primary.withValues(alpha:1.0)
          //       : AppColors.borderLight,
          //       // width: _hovered ? 2.0 : 0.0,
          // ),
            boxShadow: [
            BoxShadow(
              // color: AppColors.primary.withValues(alpha: _hovered ? 1.0 : 0.2),
              blurRadius: _hovered ? 10 : 0,
              offset: Offset(5, 5),
            ),
          ],
            ),
            child: widget.iconBuilder(color),
          ),
        ),
      ),
    );
  }
}
