class ApiEndpoints {
  // Base URLs
  static const String baseUrl = 'https://api.example.com';
  static const String apiVersion = '/v1';
  static const String apiBase = '$baseUrl$apiVersion';

  // Authentication Endpoints
  static const String login = '$apiBase/auth/login';
  static const String register = '$apiBase/auth/register';
  static const String logout = '$apiBase/auth/logout';
  static const String refreshToken = '$apiBase/auth/refresh';
  static const String forgotPassword = '$apiBase/auth/forgot-password';
  static const String resetPassword = '$apiBase/auth/reset-password';
  static const String verifyEmail = '$apiBase/auth/verify-email';
  static const String changePassword = '$apiBase/auth/change-password';
  static const String profile = '$apiBase/auth/profile';

  // Tenant Endpoints
  static const String tenants = '$apiBase/tenants';
  static String tenantById(String id) => '$tenants/$id';
  static const String tenantUsers = '$apiBase/tenant-users';
  static String tenantUserById(String id) => '$tenantUsers/$id';
  static const String tenantSettings = '$apiBase/tenant-settings';
  static String tenantSettingById(String id) => '$tenantSettings/$id';

  // User Endpoints
  static const String users = '$apiBase/users';
  static String userById(String id) => '$users/$id';
  static const String userProfile = '$apiBase/user-profile';
  static String userProfileById(String id) => '$userProfile/$id';
  static const String userPreferences = '$apiBase/user-preferences';
  static String userPreferencesById(String id) => '$userPreferences/$id';
  static const String userRoles = '$apiBase/user-roles';
  static String userRoleById(String id) => '$userRoles/$id';
  static const String userPermissions = '$apiBase/user-permissions';
  static String userPermissionById(String id) => '$userPermissions/$id';

  // Call Endpoints
  static const String calls = '$apiBase/calls';
  static String callById(String id) => '$calls/$id';
  static const String callHistory = '$apiBase/call-history';
  static String callHistoryById(String id) => '$callHistory/$id';
  static const String callRecordings = '$apiBase/call-recordings';
  static String callRecordingById(String id) => '$callRecordings/$id';
  static const String callNotes = '$apiBase/call-notes';
  static String callNoteById(String id) => '$callNotes/$id';
  static const String callAnalytics = '$apiBase/call-analytics';
  static String callAnalyticsById(String id) => '$callAnalytics/$id';
  static const String makeCall = '$apiBase/make-call';
  static const String receiveCall = '$apiBase/receive-call';
  static const String callStatus = '$apiBase/call-status';

  // Message Endpoints
  static const String messages = '$apiBase/messages';
  static String messageById(String id) => '$messages/$id';
  static const String conversations = '$apiBase/conversations';
  static String conversationById(String id) => '$conversations/$id';
  static const String messageTemplates = '$apiBase/message-templates';
  static String messageTemplateById(String id) => '$messageTemplates/$id';
  static const String sendMessage = '$apiBase/send-message';
  static const String receiveMessage = '$apiBase/receive-message';
  static const String messageStatus = '$apiBase/message-status';
  static const String messageAnalytics = '$apiBase/message-analytics';
  static String messageAnalyticsById(String id) => '$messageAnalytics/$id';

  // Lead Endpoints
  static const String leads = '$apiBase/leads';
  static String leadById(String id) => '$leads/$id';
  static const String leadNotes = '$apiBase/lead-notes';
  static String leadNoteById(String id) => '$leadNotes/$id';
  static const String leadStatus = '$apiBase/lead-status';
  static String leadStatusById(String id) => '$leadStatus/$id';
  static const String leadSources = '$apiBase/lead-sources';
  static String leadSourceById(String id) => '$leadSources/$id';
  static const String leadAnalytics = '$apiBase/lead-analytics';
  static String leadAnalyticsById(String id) => '$leadAnalytics/$id';
  static const String generateLead = '$apiBase/generate-lead';
  static const String importLeads = '$apiBase/import-leads';
  static const String exportLeads = '$apiBase/export-leads';
  static const String assignLead = '$apiBase/assign-lead';
  static const String followUpLead = '$apiBase/follow-up-lead';

  // AI Configuration Endpoints
  static const String aiConfig = '$apiBase/ai-config';
  static String aiConfigById(String id) => '$aiConfig/$id';
  static const String voiceProfiles = '$apiBase/voice-profiles';
  static String voiceProfileById(String id) => '$voiceProfiles/$id';
  static const String responseTemplates = '$apiBase/response-templates';
  static String responseTemplateById(String id) => '$responseTemplates/$id';
  static const String workflows = '$apiBase/workflows';
  static String workflowById(String id) => '$workflows/$id';
  static const String trainVoice = '$apiBase/train-voice';
  static const String testVoice = '$apiBase/test-voice';
  static const String generateResponse = '$apiBase/generate-response';
  static const String processSpeech = '$apiBase/process-speech';
  static const String analyzeSentiment = '$apiBase/analyze-sentiment';
  static const String detectLanguage = '$apiBase/detect-language';

  // Analytics Endpoints
  static const String analytics = '$apiBase/analytics';
  static String analyticsById(String id) => '$analytics/$id';
  static const String reports = '$apiBase/reports';
  static String reportById(String id) => '$reports/$id';
  static const String dashboards = '$apiBase/dashboards';
  static String dashboardById(String id) => '$dashboards/$id';
  static const String metrics = '$apiBase/metrics';
  static String metricById(String id) => '$metrics/$id';
  static const String kpis = '$apiBase/kpis';
  static String kpiById(String id) => '$kpis/$id';
  static const String exportAnalytics = '$apiBase/export-analytics';

  // Settings Endpoints
  static const String settings = '$apiBase/settings';
  static String settingById(String id) => '$settings/$id';
  static const String appearanceSettings = '$apiBase/appearance-settings';
  static String appearanceSettingById(String id) => '$appearanceSettings/$id';
  static const String notificationSettings = '$apiBase/notification-settings';
  static String notificationSettingById(String id) => '$notificationSettings/$id';
  static const String securitySettings = '$apiBase/security-settings';
  static String securitySettingById(String id) => '$securitySettings/$id';
  static const String integrationSettings = '$apiBase/integration-settings';
  static String integrationSettingById(String id) => '$integrationSettings/$id';
  static const String billingSettings = '$apiBase/billing-settings';
  static String billingSettingById(String id) => '$billingSettings/$id';

  // File Upload Endpoints
  static const String upload = '$apiBase/upload';
  static const String uploadProfileImage = '$upload/profile-image';
  static const String uploadAudio = '$upload/audio';
  static const String uploadDocument = '$upload/document';
  static const String uploadBulk = '$upload/bulk';
  static String downloadFile(String id) => '$upload/download/$id';
  static String deleteFile(String id) => '$upload/delete/$id';

  // Notification Endpoints
  static const String notifications = '$apiBase/notifications';
  static String notificationById(String id) => '$notifications/$id';
  static const String markAllRead = '$notifications/mark-all-read';
  static const String notificationPreferences = '$apiBase/notification-preferences';
  static String notificationPreferenceById(String id) => '$notificationPreferences/$id';

  // Audit Log Endpoints
  static const String auditLogs = '$apiBase/audit-logs';
  static String auditLogById(String id) => '$auditLogs/$id';
  static const String exportAuditLogs = '$apiBase/export-audit-logs';

  // WebSocket Endpoints
  static const String wsBase = 'wss://api.example.com/ws';
  static const String wsCalls = '$wsBase/calls';
  static const String wsMessages = '$wsBase/messages';
  static const String wsLeads = '$wsBase/leads';
  static const String wsNotifications = '$wsBase/notifications';
  static const String wsRealTime = '$wsBase/real-time';

  // Utility Endpoints
  static const String healthCheck = '$apiBase/health';
  static const String status = '$apiBase/status';
  static const String version = '$apiBase/version';
  static const String metricsEndpoint = '$apiBase/metrics-endpoint';
  static const String diagnostics = '$apiBase/diagnostics';

  // Get endpoint with query parameters
  static String withQueryParams(String baseUrl, Map<String, dynamic> params) {
    if (params.isEmpty) return baseUrl;

    final queryString = params.entries
        .where((entry) => entry.value != null)
        .map((entry) => '${Uri.encodeComponent(entry.key)}=${Uri.encodeComponent(entry.value.toString())}')
        .join('&');

    return '$baseUrl?$queryString';
  }

  // Get endpoint with path parameters
  static String withPathParams(String baseUrl, Map<String, dynamic> params) {
    var result = baseUrl;
    params.forEach((key, value) {
      result = result.replaceAll(':$key', value.toString());
    });
    return result;
  }
}