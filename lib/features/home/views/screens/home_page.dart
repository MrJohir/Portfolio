import 'package:flutter/material.dart';
import 'package:portfolio/core/common/widgets/nav_bar.dart';
import 'package:portfolio/core/services/scroll_service.dart';
import 'package:portfolio/features/home/views/widgets/about_section.dart';
import 'package:portfolio/features/home/views/widgets/skill_section.dart';
import 'package:portfolio/features/home/views/widgets/footer_section.dart';
import 'package:portfolio/features/home/views/widgets/hero_section.dart';
import 'package:portfolio/features/home/views/widgets/my_projects_section.dart';

/// Home page — Hero → Skills → Projects → Experience → Contact
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final scrollService = ScrollService.instance;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: scrollService.scrollController,
            child: Column(
              children: [
                // Top spacer so floating nav doesn't cover hero
                SizedBox(height: MediaQuery.paddingOf(context).top + 72),
                HeroSection(key: scrollService.homeKey),
                SkillSection(key: scrollService.skillsKey),
                MyProjects(key: scrollService.projectsKey),
                AboutSection(key: scrollService.aboutKey),
                FooterSection(key: scrollService.contactKey),
              ],
            ),
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(),
          ),
        ],
      ),
    );
  }
}
