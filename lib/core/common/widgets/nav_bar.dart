import 'package:flutter/material.dart';

import 'package:portfolio/core/services/scroll_service.dart';
import 'package:portfolio/core/utils/constants/app_colors.dart';
import 'package:portfolio/core/utils/constants/app_strings.dart';
import 'package:portfolio/core/utils/responsive/responsive.dart';
import 'package:portfolio/core/utils/theme/app_text_styles.dart';

/// Floating capsule nav bar (Razib-style)
class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          Responsive.getHorizontalPadding(context),
          12,
          Responsive.getHorizontalPadding(context),
          0,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Material(
              color: Colors.transparent,
              elevation: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 18 : 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF2C2416),
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    _buildLogo(),
                    if (isDesktop || isTablet) ...[
                      const Spacer(),
                      _buildNavLinks(compact: isTablet && !isDesktop),
                      const Spacer(),
                    ] else
                      const Spacer(),
                    _buildHireButton(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return InkWell(
      onTap: () => ScrollService.instance.scrollToHome(),
      borderRadius: BorderRadius.circular(100),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.7),
                width: 1.5,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              'MJ',
              style: AppTextStyles.small.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            AppStrings.fullName,
            style: AppTextStyles.navLink.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavLinks({bool compact = false}) {
    final scrollService = ScrollService.instance;
    final gap = compact ? 14.0 : 22.0;

    final navItems = [
      _NavItem(text: AppStrings.about, onTap: scrollService.scrollToAbout),
      _NavItem(
        text: AppStrings.projects,
        onTap: scrollService.scrollToProjects,
      ),
      _NavItem(text: AppStrings.skills, onTap: scrollService.scrollToSkills),
      _NavItem(text: AppStrings.contact, onTap: scrollService.scrollToContact),
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < navItems.length; i++) ...[
          if (i > 0) SizedBox(width: gap),
          _NavLink(text: navItems[i].text, onTap: navItems[i].onTap),
        ],
      ],
    );
  }

  Widget _buildHireButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => ScrollService.instance.scrollToContact(),
        borderRadius: BorderRadius.circular(100),
        child: Ink(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Text(
              AppStrings.hireMe,
              style: AppTextStyles.button.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 180),
          style: AppTextStyles.navLink.copyWith(
            color: _isHovered
                ? AppColors.primary
                : Colors.white.withValues(alpha: 0.78),
            fontWeight: FontWeight.w500,
          ),
          child: Text(widget.text),
        ),
      ),
    );
  }
}
