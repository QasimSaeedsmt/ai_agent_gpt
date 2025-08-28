class RouteConstants {
  // Authentication Routes
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String verifyEmail = '/verify-email';

  // Main App Routes
  static const String dashboard = '/dashboard';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String billing = '/billing';
  static const String notifications = '/notifications';

  // Call Management Routes
  static const String callHistory = '/calls/history';
  static const String callDetail = '/calls/detail';
  static const String makeCall = '/calls/make';
  static const String callAnalytics = '/calls/analytics';

  // Message Management Routes
  static const String messageInbox = '/messages/inbox';
  static const String conversation = '/messages/conversation';
  static const String messageTemplates = '/messages/templates';
  static const String composeMessage = '/messages/compose';

  // Lead Management Routes
  static const String leads = '/leads';
  static const String leadDetail = '/leads/detail';
  static const String leadForm = '/leads/form';
  static const String leadAnalytics = '/leads/analytics';
  static const String leadImport = '/leads/import';

  // AI Configuration Routes
  static const String aiConfig = '/ai/config';
  static const String voiceClone = '/ai/voice-clone';
  static const String responseTemplates = '/ai/templates';
  static const String workflows = '/ai/workflows';
  static const String aiTesting = '/ai/testing';

  // Analytics Routes
  static const String analytics = '/analytics';
  static const String reports = '/analytics/reports';
  static const String performance = '/analytics/performance';
  static const String conversion = '/analytics/conversion';

  // Settings Routes
  static const String accountSettings = '/settings/account';
  static const String teamSettings = '/settings/team';
  static const String integrationSettings = '/settings/integrations';
  static const String notificationSettings = '/settings/notifications';
  static const String securitySettings = '/settings/security';
  static const String appearanceSettings = '/settings/appearance';

  // Onboarding Routes
  static const String onboardingWelcome = '/onboarding/welcome';
  static const String onboardingProfile = '/onboarding/profile';
  static const String onboardingPreferences = '/onboarding/preferences';
  static const String onboardingComplete = '/onboarding/complete';

  // Error Routes
  static const String error404 = '/error/404';
  static const String error500 = '/error/500';
  static const String errorOffline = '/error/offline';
  static const String errorMaintenance = '/error/maintenance';

  // Utility Routes
  static const String search = '/search';
  static const String help = '/help';
  static const String feedback = '/feedback';
  static const String about = '/about';
  static const String privacy = '/privacy';
  static const String terms = '/terms';

  // Deep Link Routes
  static const String deepLinkCall = '/call';
  static const String deepLinkMessage = '/message';
  static const String deepLinkLead = '/lead';
  static const String deepLinkNotification = '/notification';

  // Modal Routes
  static const String filterModal = '/modal/filter';
  static const String sortModal = '/modal/sort';
  static const String optionsModal = '/modal/options';
  static const String confirmationModal = '/modal/confirmation';
  static const String imageViewerModal = '/modal/image-viewer';
  static const String audioPlayerModal = '/modal/audio-player';

  // Navigation Routes
  static const String navigationBottom = '/navigation/bottom';
  static const String navigationDrawer = '/navigation/drawer';
  static const String navigationTab = '/navigation/tab';

  // Get route name from path
  static String getRouteName(String path) {
    return path.split('?').first;
  }

  // Check if route requires authentication
  static bool requiresAuthentication(String route) {
    final publicRoutes = [
      login,
      signup,
      forgotPassword,
      resetPassword,
      verifyEmail,
      error404,
      error500,
      errorOffline,
      errorMaintenance,
      help,
      about,
      privacy,
      terms,
    ];

    return !publicRoutes.contains(route);
  }

  // Check if route is part of onboarding
  static bool isOnboardingRoute(String route) {
    return route.startsWith('/onboarding');
  }

  // Check if route is a modal
  static bool isModalRoute(String route) {
    return route.startsWith('/modal');
  }

  // Get parent route
  static String getParentRoute(String route) {
    final parts = route.split('/');
    if (parts.length > 2) {
      return '/${parts[1]}';
    }
    return route;
  }
}