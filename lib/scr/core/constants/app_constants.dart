class AppConstants {
  static const String appName = 'Multi-Tenant AI Agent';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // API Timeouts
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int maxEmailLength = 254;
  static const int maxPhoneLength = 20;
  static const int maxAddressLength = 200;
  static const int maxNoteLength = 1000;
  static const int maxMessageLength = 1600;

  // Cache
  static const int cacheTimeout = 300000; // 5 minutes
  static const int authCacheTimeout = 86400000; // 24 hours

  // File Sizes
  static const int maxProfileImageSize = 5242880; // 5MB
  static const int maxAudioFileSize = 10485760; // 10MB
  static const int maxDocumentSize = 20971520; // 20MB

  // Retry Policies
  static const int maxApiRetries = 3;
  static const int retryDelay = 1000; // 1 second

  // Local Storage
  static const String authBox = 'auth_box';
  static const String settingsBox = 'settings_box';
  static const String cacheBox = 'cache_box';

  // Date Formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'MMM dd, yyyy HH:mm';
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiDateTimeFormat = 'yyyy-MM-ddTHH:mm:ssZ';

  // Supported Locales
  static const List<String> supportedLocales = ['en', 'es', 'fr', 'de'];

  // Supported Currencies
  static const List<String> supportedCurrencies = ['USD', 'EUR', 'GBP', 'CAD', 'AUD'];

  // Default Settings
  static const String defaultLanguage = 'en';
  static const String defaultCurrency = 'USD';
  static const String defaultTheme = 'light';
  static const int defaultSessionTimeout = 1800000; // 30 minutes

  // Feature Flags
  static const bool enableVoiceCalls = true;
  static const bool enableSms = true;
  static const bool enableEmail = true;
  static const bool enableAiAssistance = true;
  static const bool enableAnalytics = true;
  static const bool enableMultiTenancy = true;

  // Audio Settings
  static const int audioSampleRate = 16000;
  static const int audioChannels = 1;
  static const int audioBitRate = 128000;
  static const int audioBufferSize = 4096;

  // Network Quality
  static const int poorNetworkThreshold = 2000; // 2 seconds latency
  static const int goodNetworkThreshold = 500; // 0.5 seconds latency

  // Security
  static const int pinMaxAttempts = 5;
  static const int pinLockoutTime = 300000; // 5 minutes
  static const int sessionInactivityTimeout = 900000; // 15 minutes

  // Notifications
  static const int notificationDisplayTime = 5000; // 5 seconds
  static const int maxNotifications = 100;

  // Analytics
  static const int analyticsFlushInterval = 30000; // 30 seconds
  static const int analyticsBatchSize = 20;

  // Real-time Updates
  static const int realTimeUpdateInterval = 5000; // 5 seconds
  static const int connectionRetryInterval = 3000; // 3 seconds

  // Performance Monitoring
  static const int performanceSamplingRate = 10; // 10% of sessions
  static const int crashReportSamplingRate = 100; // 100% of crashes

  // AI Configuration
  static const int maxVoiceSamples = 50;
  static const int minVoiceSamples = 10;
  static const int voiceSampleDuration = 3000; // 3 seconds
  static const int maxResponseTemplates = 100;
  static const int maxWorkflowSteps = 20;

  // Call Settings
  static const int maxCallDuration = 3600000; // 60 minutes
  static const int callRingTimeout = 30000; // 30 seconds
  static const int callRecordingRetention = 7776000000; // 90 days

  // Message Settings
  static const int messageRetentionPeriod = 7776000000; // 90 days
  static const int maxConversationAge = 31536000000; // 365 days

  // Lead Settings
  static const int leadFollowUpReminder = 86400000; // 24 hours
  static const int leadReassignmentTimeout = 172800000; // 48 hours

  // User Roles
  static const String roleSuperAdmin = 'super_admin';
  static const String roleTenantAdmin = 'tenant_admin';
  static const String roleAgent = 'agent';
  static const String roleManager = 'manager';
  static const String roleViewer = 'viewer';

  // Permission Levels
  static const int permissionRead = 1;
  static const int permissionWrite = 2;
  static const int permissionDelete = 4;
  static const int permissionAdmin = 8;

  // Error Codes
  static const int errorNetworkUnavailable = 1001;
  static const int errorUnauthorized = 1002;
  static const int errorForbidden = 1003;
  static const int errorNotFound = 1004;
  static const int errorValidation = 1005;
  static const int errorServer = 1006;
  static const int errorTimeout = 1007;
  static const int errorUnknown = 1008;

  // Success Codes
  static const int successCreated = 2001;
  static const int successUpdated = 2002;
  static const int successDeleted = 2003;
  static const int successOperation = 2004;
}