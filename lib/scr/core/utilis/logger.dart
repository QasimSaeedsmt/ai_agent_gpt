import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warning, error, critical }

class Logger {
  static final Logger _instance = Logger._internal();
  factory Logger() => _instance;
  Logger._internal();

  static const String _appName = 'MultiTenantAIAgent';
  static LogLevel _minLogLevel = kDebugMode ? LogLevel.debug : LogLevel.info;

  static void setMinLogLevel(LogLevel level) {
    _minLogLevel = level;
  }

   static void debug(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
     _instance._log(LogLevel.debug, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  static void info(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _instance._log(LogLevel.info, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  static void warning(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _instance._log(LogLevel.warning, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  static void error(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _instance._log(LogLevel.error, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  static void critical(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _instance._log(LogLevel.critical, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  void _log(LogLevel level, String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    if (level.index < _minLogLevel.index) return;

    final String levelName = level.toString().split('.').last.toUpperCase();
    final String logTag = tag != null ? '$_appName.$tag' : _appName;
    final String timestamp = DateTime.now().toIso8601String();
    final String logMessage = '[$timestamp] [$levelName] $message';

    if (level == LogLevel.error || level == LogLevel.critical) {
      developer.log(logMessage, name: logTag, error: error, stackTrace: stackTrace, level: level.index);
    } else {
      developer.log(logMessage, name: logTag, level: level.index);
    }

    if (kDebugMode) {
      print('$logTag: $logMessage');
      if (error != null) {
        print('Error: $error');
      }
      if (stackTrace != null) {
        print('Stack Trace: $stackTrace');
      }
    }
  }

  static void logNetworkRequest(String method, String url, {Map<String, dynamic>? headers, dynamic body}) {
    if (_minLogLevel.index > LogLevel.debug.index) return;

    final String logMessage = '''
Network Request:
  Method: $method
  URL: $url
  Headers: ${headers?.toString() ?? 'None'}
  Body: ${body?.toString() ?? 'None'}
''';

    debug(logMessage, tag: 'Network');
  }

  static void logNetworkResponse(String method, String url, int statusCode, {dynamic body, Map<String, dynamic>? headers}) {
    if (_minLogLevel.index > LogLevel.debug.index) return;

    final String logMessage = '''
Network Response:
  Method: $method
  URL: $url
  Status Code: $statusCode
  Headers: ${headers?.toString() ?? 'None'}
  Body: ${body?.toString() ?? 'None'}
''';

    debug(logMessage, tag: 'Network');
  }
}
