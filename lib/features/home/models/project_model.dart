import 'package:portfolio/core/utils/constants/app_images.dart';

/// Project model for portfolio projects
class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.category,
    required this.title,
    required this.summary,
    required this.descriptionPoints,
    required this.techStack,
    required this.images,
    this.isLive = false,
    this.githubUrl,
    this.playStoreUrl,
    this.appStoreUrl,
  });

  final String id;
  final String category;
  final String title;
  final String summary;
  final List<String> descriptionPoints;
  final List<String> techStack;
  final List<String> images;
  final bool isLive;
  final String? githubUrl;
  final String? playStoreUrl;
  final String? appStoreUrl;

  String get coverImage => images.isNotEmpty ? images.first : '';

  List<String> get screenshotImages =>
      images.length > 1 ? images.sublist(1) : images;

  bool get hasPlayStore =>
      playStoreUrl != null && playStoreUrl!.isNotEmpty;

  bool get hasAppStore => appStoreUrl != null && appStoreUrl!.isNotEmpty;

  bool get hasGithub => githubUrl != null && githubUrl!.isNotEmpty;

  bool get isOnBothStores => hasPlayStore && hasAppStore;
}

/// Static list of all portfolio projects
class ProjectData {
  ProjectData._();

  static const String githubBaseUrl = 'https://github.com/MrJohir';

  static final List<ProjectModel> projects = [
    ProjectModel(
      id: 'crust_pizza',
      category: 'Food Ordering App',
      title: 'Crust Pizza Co.',
      summary:
          'Food ordering app with Olo Ordering & Auth, customizable baskets, and pickup, delivery, and curbside checkout.',
      descriptionPoints: [
        'Integrated Olo Ordering and Auth for menus, baskets, and multi-channel checkout.',
        'Shipped Apple Pay, credit cards, gift cards, and split payments.',
        'Built loyalty rewards and live order tracking with iOS Live Activities (Dynamic Island).',
        'Real-time order status updates via Pusher.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'Olo API',
        'Apple Pay',
        'Pusher',
        'Live Activities',
      ],
      images: AppImages.crustPizzaImages,
      isLive: false,
    ),
    ProjectModel(
      id: 'deep_quran',
      category: 'Islamic Mobile Application',
      title: 'Deep Quran',
      summary:
          'Production-ready Islamic app for Quran reading, memorization, audio recitation, and gamified spiritual growth.',
      descriptionPoints: [
        'Complete Quran reading with audio, bookmarks, search, and Tafsir support.',
        'Gamification with missions, XP, leaderboards, and achievements.',
        'Firebase Auth, FCM push notifications, and subscription payments.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'GetX',
        'Firebase',
        'sqflite',
        'FCM',
      ],
      images: AppImages.deepQuranImages,
      isLive: true,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.deepquran.app',
    ),
    ProjectModel(
      id: 'macrofit',
      category: 'Health & Fitness',
      title: 'Macrofit Online',
      summary:
          'Health and fitness dashboard for tracking progress, nutrition planning, workouts, and coach video chat.',
      descriptionPoints: [
        'Countdown tasks, check-ins for weight, measurements, and progress photos.',
        'Meal and snack planning with grocery lists and recipes.',
        'Workout videos, coach chat via video call, and subscription tracking.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'GetX',
        'Firebase',
        'Video Call',
        'Subscriptions',
      ],
      images: AppImages.macrofitImages,
      isLive: true,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.macrofitApp.online',
      appStoreUrl:
          'https://apps.apple.com/us/app/macrofit-online/id1622981560',
    ),
    ProjectModel(
      id: 'xsim',
      category: 'eSIM Marketplace',
      title: 'xSim',
      summary:
          'Global eSIM travel marketplace to browse and buy country/region data plans with multi-provider support.',
      descriptionPoints: [
        'Purchase via Stripe, PayPal, and In-App Purchase with QR/SM-DP+ install flows.',
        'Guest-first auth, usage tracking, top-ups, gift cards, and referrals.',
        'Multi-language support and real-time support chat on an Airalo-integrated reseller platform.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'Stripe',
        'PayPal',
        'IAP',
        'REST API',
      ],
      images: AppImages.xSimImages,
      isLive: true,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.adevs.xsim',
    ),
    ProjectModel(
      id: 'med_connect',
      category: 'Hospital Management',
      title: 'Med Connect',
      summary:
          'Multi-role healthcare app for doctors, nurses, clinics, and patients with appointments and video consults.',
      descriptionPoints: [
        'Appointment booking, management, and real-time reminders.',
        'Real-time messaging and Agora video/audio consultations.',
        'Offline-first secure architecture with WebSocket communication.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'GetX',
        'Firebase',
        'Agora',
        'WebSocket',
      ],
      images: AppImages.medConnectImages,
      isLive: true,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.medconnect.ge.app',
      appStoreUrl: 'https://apps.apple.com/us/app/med-connect/id6762121040',
    ),
    ProjectModel(
      id: 'go_get_a_genie',
      category: 'AI Task Manager',
      title: 'Go Get A Genie',
      summary:
          'AI-driven project and task manager for planning, automation, and real-time collaboration.',
      descriptionPoints: [
        'AI-assisted project planning and task automation.',
        'Real-time updates and multi-language support.',
        'Collaboration tools for seamless team workflows.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'AI',
        'Firebase',
        'REST API',
      ],
      images: AppImages.goGetImages,
      isLive: true,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.gogetagenie.app',
    ),
    ProjectModel(
      id: 'reparo',
      category: 'Service Booking Platform',
      title: 'Reparo',
      summary:
          'Subscription-based service marketplace connecting customers with providers via booking, maps, and payments.',
      descriptionPoints: [
        'End-to-end booking with real-time availability and role-based dashboards.',
        'Stripe payments with subscription management.',
        'Google Maps GPS tracking and AI-powered chat with push notifications.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'GetX',
        'Stripe',
        'Google Maps',
        'Firebase',
      ],
      images: AppImages.reparoImages,
      isLive: true,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.gentleman.app',
      appStoreUrl: 'https://apps.apple.com/us/app/reparo/id6756050921',
    ),
    ProjectModel(
      id: 'trade_bridge',
      category: 'E-Commerce Marketplace',
      title: 'TradeBridge',
      summary:
          'Dual-role e-commerce platform with buyer and seller workflows, checkout, and order tracking.',
      descriptionPoints: [
        'Full shopping lifecycle: discovery, cart, checkout, tracking, returns, and refunds.',
        'Seller inventory, subscriptions, promotions, and analytics.',
        'OTP auth, JWT sessions, and Firebase push notifications.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'GetX',
        'REST API',
        'Firebase',
        'JWT',
      ],
      images: AppImages.tradeBridgeImages,
      isLive: false,
      githubUrl: '$githubBaseUrl/Trade_Bridge',
    ),
    ProjectModel(
      id: 'medix',
      category: 'Medical Management System',
      title: 'Medix',
      summary:
          'Medical management system for clinical documentation, SOP governance, and emergency workflows.',
      descriptionPoints: [
        'Role-based access (Trainee, Admin, Super Admin) with secure authentication.',
        'Medical calculators and AI-assisted triage for clinical decisions.',
        'Offline-first draft management for reports and SOPs.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'GetX',
        'Firebase',
        'Hive',
        'AI',
      ],
      images: AppImages.medixImages,
      isLive: false,
      githubUrl: '$githubBaseUrl/Medix',
    ),
    ProjectModel(
      id: 'brain_guard',
      category: 'Mental Wellness App',
      title: 'BrainGuard',
      summary:
          'Privacy-focused mental wellness and addiction recovery app with AI coaching and habit analytics.',
      descriptionPoints: [
        'AI coaching over WebSockets with daily check-ins and coping tools.',
        'Journaling, meditation, milestones, and anonymous community features.',
        'Biometric auth, offline support, and Stripe subscriptions.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'GetX',
        'WebSockets',
        'Stripe',
        'Biometric',
      ],
      images: AppImages.brainGurdImages,
      isLive: false,
      githubUrl: '$githubBaseUrl/BrainGuard',
    ),
  ];

  static ProjectModel getProjectById(String id) {
    return projects.firstWhere(
      (project) => project.id == id,
      orElse: () => projects.first,
    );
  }

  static ProjectModel getProjectByIndex(int index) {
    if (index < 0 || index >= projects.length) {
      return projects.first;
    }
    return projects[index];
  }
}
