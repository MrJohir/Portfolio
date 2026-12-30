import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/app_colors.dart';
import 'package:portfolio/core/utils/constants/app_strings.dart';
import 'package:portfolio/core/utils/responsive/responsive.dart';
import 'package:portfolio/core/utils/theme/app_text_styles.dart';

/// Single skills section — equal-height category cards
class SkillSection extends StatelessWidget {
  const SkillSection({super.key});

  static final List<_SkillCategoryData> _categories = [
    _SkillCategoryData(
      title: 'Programming Languages',
      icon: Icons.code,
      iconColor: AppColors.blue,
      skills: ['Dart', 'Kotlin', 'Swift', 'Java', 'C', 'C++'],
    ),
    _SkillCategoryData(
      title: 'Mobile Development',
      icon: Icons.phone_android,
      iconColor: AppColors.purple,
      skills: ['Flutter', 'Flutter SDK', 'Native', 'Android SDK', 'iOS SDK'],
    ),
    _SkillCategoryData(
      title: 'Architecture & Design Patterns',
      icon: Icons.sync_alt,
      iconColor: AppColors.orange,
      skills: [
        'SOLID Principles',
        'MVVM',
        'MVC',
        'Clean Architecture',
        'Repository Pattern',
      ],
    ),
    _SkillCategoryData(
      title: 'State Management & Local Storage',
      icon: Icons.cloud,
      iconColor: AppColors.green,
      skills: [
        'GetX',
        'Provider',
        'Riverpod',
        'Sqflite',
        'Shared Preferences',
        'Secure Storage',
        'Hive',
      ],
    ),
    _SkillCategoryData(
      title: 'REST APIs & Firebase',
      icon: Icons.bolt,
      iconColor: AppColors.indigo,
      skills: [
        'REST APIs',
        'Olo Ordering API',
        'Firebase',
        'Crashlytics',
        'Complex JSON Handling',
      ],
    ),
    _SkillCategoryData(
      title: 'Real-time & AI Integrations',
      icon: Icons.payments_outlined,
      iconColor: AppColors.red,
      skills: [
        'WebSockets',
        'Socket.IO',
        'Agora RTC',
        'AI Integration',
        'iOS Live Activities',
        'Pusher',
      ],
    ),
    _SkillCategoryData(
      title: 'Payments & Authentication',
      icon: Icons.security,
      iconColor: AppColors.blue,
      skills: [
        'Stripe',
        'SSLCommerz',
        'Apple Pay',
        'In-App Purchase',
        'Social Login',
        'Apple Login',
        // 'Google & Apple Maps',
      ],
    ),
    _SkillCategoryData(
      title: 'Tools, Deployment & Others',
      icon: Icons.build_circle_outlined,
      iconColor: AppColors.primary,
      skills: [
        'Git',
        'GitHub',
        // 'Android Studio',
        'Xcode',
        // 'VS Code',
        'Play Store',
        'App Store',
        'Sentry',
        // 'Klaviyo',
        'Google & Apple Maps',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);
    final crossAxisCount = isDesktop ? 4 : (isTablet ? 2 : 1);

    // Fixed card height so sparse cards keep empty space (equal heights)
    final cardHeight = Responsive.value<double>(
      context: context,
      mobile: 168,
      tablet: 176,
      desktop: 184,
    );

    return ResponsiveContainer(
      padding: Responsive.sectionPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.skillsSectionTitle,
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              AppStrings.skillsSectionSubtitle,
              style: AppTextStyles.bodyText,
            ),
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              const gap = 16.0;
              final width = crossAxisCount == 1
                  ? constraints.maxWidth
                  : (constraints.maxWidth - gap * (crossAxisCount - 1)) /
                        crossAxisCount;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: _categories
                    .map(
                      (category) => SizedBox(
                        width: width,
                        height: cardHeight,
                        child: _SkillCategoryCard(data: category),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryData {
  const _SkillCategoryData({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.skills,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final List<String> skills;
}

class _SkillCategoryCard extends StatelessWidget {
  const _SkillCategoryCard({required this.data});

  final _SkillCategoryData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              offset: Offset(5, 5),
            ),
          ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: data.iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(data.icon, color: data.iconColor, size: 18),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  data.title,
                  style: AppTextStyles.workTitle.copyWith(fontSize: 14),
                  // maxLines: 2,
                  // overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Align(
              alignment: Alignment.topLeft,
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: data.skills
                    .map(
                      (skill) =>
                          _SkillChip(label: skill, color: data.iconColor),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
        // boxShadow: [
        //     BoxShadow(
        //       // color: color.withValues(alpha: 0.2),
        //       blurRadius: 5,
        //       color: Colors.black.withValues(alpha: 0.1),
        //       offset: Offset(5, 5),
        //     ),
        //   ],
      ),
      child: Text(
        label,
        style: AppTextStyles.small.copyWith(
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
