import 'package:flutter/material.dart';

import 'package:portfolio/core/common/widgets/network_image.dart';
import 'package:portfolio/core/utils/constants/app_colors.dart';
import 'package:portfolio/core/utils/constants/app_strings.dart';
import 'package:portfolio/core/utils/helpers/url_launcher_helper.dart';
import 'package:portfolio/core/utils/responsive/responsive.dart';
import 'package:portfolio/core/utils/theme/app_text_styles.dart';
import 'package:portfolio/features/home/models/project_model.dart';

/// Projects section — equal-height 3 / 2 / 1 card grid
class MyProjects extends StatelessWidget {
  const MyProjects({super.key});

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = Responsive.projectCrossAxisCount(context);

    return ResponsiveContainer(
      padding: Responsive.sectionPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.myProjects, style: AppTextStyles.sectionTitle),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              AppStrings.projectsSubtitle,
              style: AppTextStyles.bodyText,
            ),
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              const gap = 24.0;
              final cardWidth =
                  (constraints.maxWidth - gap * (crossAxisCount - 1)) /
                      crossAxisCount;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: ProjectData.projects
                    .map(
                      (project) => SizedBox(
                        width: cardWidth,
                        child: _ProjectCard(project: project),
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

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.project});

  final ProjectModel project;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  /// Fixed summary block ≈ 3 lines at body height 1.55
  static const double _summaryHeight = 66;

  /// Fixed tech chip area (up to ~2 rows)
  static const double _techHeight = 56;

  /// Always reserve screenshot strip space so card heights match
  static const double _shotsHeight = 112;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final shots = project.screenshotImages;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withValues(alpha:1.0)
                : AppColors.borderLight,
                // width: _hovered ? 2.0 : 0.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _hovered ? 1.0 : 0.1),
              blurRadius: _hovered ? 10 : 0,
              offset: Offset(5, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _openDetails(context, project),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: AppNetworkImage(
                      imageUrl: project.coverImage,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 28,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                project.title,
                                style: AppTextStyles.cardTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (project.isLive)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Live',
                                  style: AppTextStyles.small.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        project.category,
                        style: AppTextStyles.primaryAccent,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: _summaryHeight,
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            project.summary,
                            style: AppTextStyles.body.copyWith(height: 1.55),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: _techHeight,
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: project.techStack
                                .take(5)
                                .map((tech) => _TechPill(label: tech))
                                .toList(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        height: _shotsHeight,
                        child: shots.isEmpty
                            ? const SizedBox.shrink()
                            : ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: shots.length.clamp(0, 8),
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 8),
                                itemBuilder: (context, index) {
                                  return _PhoneThumb(imageUrl: shots[index]);
                                },
                              ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          if (project.hasPlayStore)
                            _StoreChip(
                              label: AppStrings.playStore,
                              icon: Icons.android,
                              onTap: () => UrlLauncherHelper.launch(
                                project.playStoreUrl!,
                              ),
                            ),
                          if (project.hasPlayStore && project.hasAppStore)
                            const SizedBox(width: 8),
                          if (project.hasAppStore)
                            _StoreChip(
                              label: AppStrings.appStore,
                              icon: Icons.apple,
                              onTap: () => UrlLauncherHelper.launch(
                                project.appStoreUrl!,
                              ),
                            ),
                          if (!project.isLive && project.hasGithub)
                            _StoreChip(
                              label: AppStrings.viewOnGithub,
                              icon: Icons.code,
                              onTap: () => UrlLauncherHelper.launch(
                                project.githubUrl!,
                              ),
                            ),
                          const Spacer(),
                          Text(
                            AppStrings.viewDetails,
                            style: AppTextStyles.small.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward,
                            size: 14,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openDetails(BuildContext context, ProjectModel project) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _ProjectDetailsSheet(project: project),
    );
  }
}

class _PhoneThumb extends StatelessWidget {
  const _PhoneThumb({required this.imageUrl});

  final String imageUrl;
  static const double height = 112;

  @override
  Widget build(BuildContext context) {
    final width = height * 0.48;
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(9),
        child: AppNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          width: width,
          height: height,
        ),
      ),
    );
  }
}

class _PhoneMockup extends StatelessWidget {
  const _PhoneMockup({required this.imageUrl, this.height = 320});

  final String imageUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    final width = height * 0.48;
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: AppNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          width: width,
          height: height,
        ),
      ),
    );
  }
}

class _TechPill extends StatelessWidget {
  const _TechPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
        color: AppColors.backgroundLight,
      ),
      child: Text(
        label,
        style: AppTextStyles.small.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _StoreChip extends StatelessWidget {
  const _StoreChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              label,
              style: AppTextStyles.small.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectDetailsSheet extends StatefulWidget {
  const _ProjectDetailsSheet({required this.project});

  final ProjectModel project;

  @override
  State<_ProjectDetailsSheet> createState() => _ProjectDetailsSheetState();
}

class _ProjectDetailsSheetState extends State<_ProjectDetailsSheet> {
  late final PageController _pageController;
  int _page = 0;

  List<String> get _shots {
    final shots = widget.project.screenshotImages;
    return shots.isNotEmpty ? shots : widget.project.images;
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    if (index < 0 || index >= _shots.length) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;
    final phoneHeight = Responsive.value<double>(
      context: context,
      mobile: 280,
      tablet: 340,
      desktop: 380,
    );

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderLight,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              project.title,
                              style: AppTextStyles.sectionTitle,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              project.category,
                              style: AppTextStyles.primaryAccent,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  if (_shots.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      height: phoneHeight + 8,
                      child: Row(
                        children: [
                          _CarouselArrow(
                            icon: Icons.chevron_left,
                            enabled: _page > 0,
                            onTap: () => _goTo(_page - 1),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount: _shots.length,
                              onPageChanged: (i) => setState(() => _page = i),
                              itemBuilder: (context, index) {
                                return Center(
                                  child: _PhoneMockup(
                                    imageUrl: _shots[index],
                                    height: phoneHeight,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          _CarouselArrow(
                            icon: Icons.chevron_right,
                            enabled: _page < _shots.length - 1,
                            onTap: () => _goTo(_page + 1),
                          ),
                        ],
                      ),
                    ),
                    if (_shots.length > 1) ...[
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _shots.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: i == _page ? 16 : 6,
                            height: 6,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: i == _page
                                  ? AppColors.primary
                                  : AppColors.borderLight,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                  const SizedBox(height: 20),
                  Text(project.summary, style: AppTextStyles.body),
                  const SizedBox(height: 16),
                  ...project.descriptionPoints.map(
                    (point) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 6),
                            child: Icon(
                              Icons.circle,
                              size: 6,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(point, style: AppTextStyles.body),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: project.techStack
                        .map((tech) => _TechPill(label: tech))
                        .toList(),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      if (project.hasPlayStore)
                        _StoreChip(
                          label: AppStrings.playStore,
                          icon: Icons.android,
                          onTap: () =>
                              UrlLauncherHelper.launch(project.playStoreUrl!),
                        ),
                      if (project.hasAppStore)
                        _StoreChip(
                          label: AppStrings.appStore,
                          icon: Icons.apple,
                          onTap: () =>
                              UrlLauncherHelper.launch(project.appStoreUrl!),
                        ),
                      if (project.hasGithub)
                        _StoreChip(
                          label: AppStrings.viewOnGithub,
                          icon: Icons.code,
                          onTap: () =>
                              UrlLauncherHelper.launch(project.githubUrl!),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CarouselArrow extends StatelessWidget {
  const _CarouselArrow({
    required this.icon,
    required this.onTap,
    required this.enabled,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: enabled
                ? AppColors.primary.withValues(alpha: 0.1)
                : AppColors.borderLight.withValues(alpha: 0.5),
            border: Border.all(
              color: enabled
                  ? AppColors.primary.withValues(alpha: 0.35)
                  : AppColors.borderLight,
            ),
          ),
          child: Icon(
            icon,
            color: enabled ? AppColors.primary : AppColors.textLight,
          ),
        ),
      ),
    );
  }
}
