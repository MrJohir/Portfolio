import 'package:flutter/material.dart';

import 'package:portfolio/core/utils/constants/app_colors.dart';
import 'package:portfolio/core/utils/constants/app_strings.dart';
import 'package:portfolio/core/utils/responsive/responsive.dart';
import 'package:portfolio/core/utils/theme/app_text_styles.dart';

/// Career section — Work Experience + Education (aligned on desktop)
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return ResponsiveContainer(
      padding: Responsive.sectionPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.careerTitle,
            style: AppTextStyles.label.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          Text(
            '${AppStrings.workExperience} & ${AppStrings.education}',
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: 8),
          Text(AppStrings.careerSubtitle, style: AppTextStyles.bodyText),
          const SizedBox(height: 32),
          if (isDesktop)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: const [
                  Expanded(child: _ExperienceColumn()),
                  SizedBox(width: 32),
                  Expanded(child: _EducationColumn()),
                ],
              ),
            )
          else ...[
            const _ExperienceColumn(),
            const SizedBox(height: 32),
            const _EducationColumn(),
          ],
        ],
      ),
    );
  }
}

class _ExperienceColumn extends StatelessWidget {
  const _ExperienceColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.workExperience, style: AppTextStyles.cardTitle),
        const SizedBox(height: 16),
        const _ExperienceItem(
          title: AppStrings.roleAdevs,
          company: AppStrings.companyAdevs,
          period: AppStrings.periodAdevs,
          isActive: true,
        ),
        const SizedBox(height: 14),
        const _ExperienceItem(
          title: AppStrings.roleSoftvency,
          company: AppStrings.companySoftvency,
          period: AppStrings.periodSoftvency,
          isActive: false,
        ),
      ],
    );
  }
}

class _EducationColumn extends StatelessWidget {
  const _EducationColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.education, style: AppTextStyles.cardTitle),
        const SizedBox(height: 16),
        const _EducationItem(
          degree: AppStrings.bscDegree,
          institution: AppStrings.university,
          year: AppStrings.graduationYear,
          grade: AppStrings.cgpa,
        ),
        const SizedBox(height: 24),
        Text(AppStrings.certifications, style: AppTextStyles.cardTitle),
        const SizedBox(height: 16),
        const _CertificationItem(title: AppStrings.certification1),
        const SizedBox(height: 8),
        const _CertificationItem(title: AppStrings.certification2),
      ],
    );
  }
}

class _EducationItem extends StatelessWidget {
  const _EducationItem({
    required this.degree,
    required this.institution,
    required this.year,
    required this.grade,
  });

  final String degree;
  final String institution;
  final String year;
  final String grade;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(degree, style: AppTextStyles.workTitle)),
              const SizedBox(width: 8),
              Text(year, style: AppTextStyles.primaryAccent),
            ],
          ),
          const SizedBox(height: 6),
          Text(institution, style: AppTextStyles.small),
          const SizedBox(height: 4),
          Text(
            grade,
            style: AppTextStyles.small.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _CertificationItem extends StatelessWidget {
  const _CertificationItem({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.verified, color: AppColors.primary, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(title, style: AppTextStyles.small)),
      ],
    );
  }
}

class _ExperienceItem extends StatelessWidget {
  const _ExperienceItem({
    required this.title,
    required this.company,
    required this.period,
    this.isActive = false,
  });

  final String title;
  final String company;
  final String period;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(title, style: AppTextStyles.workTitle)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primary : AppColors.textLight,
                  borderRadius: BorderRadius.circular(12),
                  
                ),
                child: Text(
                  isActive ? 'Current' : 'Past',
                  style: AppTextStyles.small.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            company,
            style: AppTextStyles.body.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(period, style: AppTextStyles.small),
        ],
      ),
    );
  }
}
