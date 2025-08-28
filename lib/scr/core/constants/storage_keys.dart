class StorageKeys {
  // Authentication Keys
  static const String authToken = 'auth_token';
  static const String refreshToken = 'refresh_token';
  static const String tokenExpiry = 'token_expiry';
  static const String userId = 'user_id';
  static const String tenantId = 'tenant_id';
  static const String userEmail = 'user_email';
  static const String userRole = 'user_role';
  static const String permissions = 'permissions';
  static const String isLoggedIn = 'is_logged_in';
  static const String loginTime = 'login_time';
  static const String sessionId = 'session_id';

  // User Preferences
  static const String themeMode = 'theme_mode';
  static const String languageCode = 'language_code';
  static const String countryCode = 'country_code';
  static const String currencyCode = 'currency_code';
  static const String dateFormat = 'date_format';
  static const String timeFormat = 'time_format';
  static const String timeZone = 'time_zone';
  static const String fontSize = 'font_size';
  static const String reduceMotion = 'reduce_motion';
  static const String highContrast = 'high_contrast';
  static const String screenReader = 'screen_reader';

  // App Settings
  static const String appVersion = 'app_version';
  static const String buildNumber = 'build_number';
  static const String firstLaunch = 'first_launch';
  static const String lastUpdate = 'last_update';
  static const String analyticsEnabled = 'analytics_enabled';
  static const String crashReportingEnabled = 'crash_reporting_enabled';
  static const String performanceMonitoringEnabled = 'performance_monitoring_enabled';
  static const String marketingEmailsEnabled = 'marketing_emails_enabled';
  static const String pushNotificationsEnabled = 'push_notifications_enabled';
  static const String emailNotificationsEnabled = 'email_notifications_enabled';
  static const String smsNotificationsEnabled = 'sms_notifications_enabled';

  // Call Settings
  static const String callerId = 'caller_id';
  static const String callRecordingEnabled = 'call_recording_enabled';
  static const String callTranscriptionEnabled = 'call_transcription_enabled';
  static const String defaultCallDevice = 'default_call_device';
  static const String callVolume = 'call_volume';
  static const String callQuality = 'call_quality';
  static const String echoCancellation = 'echo_cancellation';
  static const String noiseSuppression = 'noise_suppression';
  static const String autoAnswer = 'auto_answer';
  static const String showCallerInfo = 'show_caller_info';

  // Message Settings
  static const String defaultMessageType = 'default_message_type';
  static const String messageSignature = 'message_signature';
  static const String autoReplyEnabled = 'auto_reply_enabled';
  static const String autoReplyMessage = 'auto_reply_message';
  static const String deliveryReportsEnabled = 'delivery_reports_enabled';
  static const String readReceiptsEnabled = 'read_receipts_enabled';
  static const String messagePreview = 'message_preview';
  static const String groupMessaging = 'group_messaging';
  static const String mediaCompression = 'media_compression';

  // Lead Settings
  static const String defaultLeadStatus = 'default_lead_status';
  static const String defaultLeadSource = 'default_lead_source';
  static const String leadAssignmentMode = 'lead_assignment_mode';
  static const String followUpReminder = 'follow_up_reminder';
  static const String leadScoreWeights = 'lead_score_weights';
  static const String duplicateCheckEnabled = 'duplicate_check_enabled';
  static const String autoLeadCreation = 'auto_lead_creation';
  static const String leadImportSettings = 'lead_import_settings';

  // AI Settings
  static const String aiEnabled = 'ai_enabled';
  static const String defaultVoiceProfile = 'default_voice_profile';
  static const String speechRecognitionLanguage = 'speech_recognition_language';
  static const String textToSpeechLanguage = 'text_to_speech_language';
  static const String sentimentAnalysisEnabled = 'sentiment_analysis_enabled';
  static const String languageDetectionEnabled = 'language_detection_enabled';
  static const String entityExtractionEnabled = 'entity_extraction_enabled';
  static const String responseGenerationEnabled = 'response_generation_enabled';
  static const String conversationAnalyticsEnabled = 'conversation_analytics_enabled';

  // Notification Settings
  static const String notificationSound = 'notification_sound';
  static const String notificationVibration = 'notification_vibration';
  static const String notificationLED = 'notification_led';
  static const String notificationPriority = 'notification_priority';
  static const String doNotDisturb = 'do_not_disturb';
  static const String doNotDisturbStart = 'do_not_disturb_start';
  static const String doNotDisturbEnd = 'do_not_disturb_end';
  static const String quietHours = 'quiet_hours';

  // Security Settings
  static const String biometricAuthEnabled = 'biometric_auth_enabled';
  static const String pinAuthEnabled = 'pin_auth_enabled';
  static const String autoLockEnabled = 'auto_lock_enabled';
  static const String autoLockTimeout = 'auto_lock_timeout';
  static const String sessionTimeout = 'session_timeout';
  static const String passwordComplexity = 'password_complexity';
  static const String passwordHistory = 'password_history';
  static const String failedAttempts = 'failed_attempts';
  static const String lockoutTime = 'lockout_time';

  // Cache Keys
  static const String userProfileCache = 'user_profile_cache';
  static const String tenantSettingsCache = 'tenant_settings_cache';
  static const String callHistoryCache = 'call_history_cache';
  static const String messageInboxCache = 'message_inbox_cache';
  static const String leadsCache = 'leads_cache';
  static const String aiConfigCache = 'ai_config_cache';
  static const String analyticsCache = 'analytics_cache';
  static const String notificationsCache = 'notifications_cache';
  static const String dashboardCache = 'dashboard_cache';

  // Temporary Storage
  static const String tempCallData = 'temp_call_data';
  static const String tempMessageData = 'temp_message_data';
  static const String tempLeadData = 'temp_lead_data';
  static const String tempUploadData = 'temp_upload_data';
  static const String tempFormData = 'temp_form_data';
  static const String tempSearchData = 'temp_search_data';
  static const String tempFilterData = 'temp_filter_data';

  // Form Data
  static const String loginFormData = 'login_form_data';
  static const String signupFormData = 'signup_form_data';
  static const String callFormData = 'call_form_data';
  static const String messageFormData = 'message_form_data';
  static const String leadFormData = 'lead_form_data';
  static const String aiConfigFormData = 'ai_config_form_data';
  static const String settingsFormData = 'settings_form_data';

  // State Management
  static const String appState = 'app_state';
  static const String authState = 'auth_state';
  static const String callState = 'call_state';
  static const String messageState = 'message_state';
  static const String leadState = 'lead_state';
  static const String aiConfigState = 'ai_config_state';
  static const String analyticsState = 'analytics_state';
  static const String notificationState = 'notification_state';

  // Navigation State
  static const String currentRoute = 'current_route';
  static const String previousRoute = 'previous_route';
  static const String navigationHistory = 'navigation_history';
  static const String bottomNavIndex = 'bottom_nav_index';
  static const String drawerState = 'drawer_state';
  static const String tabState = 'tab_state';

  // Feature Flags
  static const String featuresEnabled = 'features_enabled';
  static const String experimentalFeatures = 'experimental_features';
  static const String betaFeatures = 'beta_features';
  static const String deprecatedFeatures = 'deprecated_features';

  // Analytics
  static const String analyticsUserId = 'analytics_user_id';
  static const String analyticsSessionId = 'analytics_session_id';
  static const String analyticsEvents = 'analytics_events';
  static const String analyticsUserProperties = 'analytics_user_properties';
  static const String analyticsDeviceProperties = 'analytics_device_properties';

  // Error Logging
  static const String errorLogs = 'error_logs';
  static const String crashReports = 'crash_reports';
  static const String performanceMetrics = 'performance_metrics';
  static const String networkLogs = 'network_logs';

  // Migration
  static const String dataMigrationVersion = 'data_migration_version';
  static const String schemaVersion = 'schema_version';
  static const String lastMigrationTime = 'last_migration_time';

  // Backup and Restore
  static const String lastBackupTime = 'last_backup_time';
  static const String backupLocation = 'backup_location';
  static const String restorePoint = 'restore_point';
  static const String autoBackupEnabled = 'auto_backup_enabled';
  static const String backupFrequency = 'backup_frequency';

  // Get storage key with prefix
  static String withPrefix(String prefix, String key) {
    return '${prefix}_$key';
  }

  // Get storage key with tenant context
  static String withTenant(String tenantId, String key) {
    return 'tenant_${tenantId}_$key';
  }

  // Get storage key with user context
  static String withUser(String userId, String key) {
    return 'user_${userId}_$key';
  }
}