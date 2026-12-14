import 'package:flutter/material.dart';

/// Service to manage smooth scrolling to different sections of the portfolio
class ScrollService {
  ScrollService._();
  static final ScrollService instance = ScrollService._();

  /// ScrollController for the main page
  final ScrollController scrollController = ScrollController();

  /// GlobalKeys for each section
  final GlobalKey homeKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  /// Scroll to a specific section with smooth animation
  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void scrollToHome() => scrollToSection(homeKey);

  void scrollToAbout() => scrollToSection(aboutKey);

  void scrollToProjects() => scrollToSection(projectsKey);

  void scrollToSkills() => scrollToSection(skillsKey);

  void scrollToContact() => scrollToSection(contactKey);

  void dispose() {
    scrollController.dispose();
  }
}
