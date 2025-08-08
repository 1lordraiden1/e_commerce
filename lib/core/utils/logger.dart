import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// A service for logging messages with different severity levels.
/// 
/// This logger provides methods for logging debug, info, warning, and error messages.
/// It respects the current environment settings to control log output.
class LoggerService {
  static final LoggerService _instance = LoggerService._internal();
  
  factory LoggerService() {
    return _instance;
  }
  
  LoggerService._internal();
  
  bool get _isDebugMode {
    // Check if we're in debug mode or if debug logging is explicitly enabled
    return kDebugMode || (dotenv.env['DEBUG_MODE']?.toLowerCase() == 'true');
  }
  
  /// Logs a debug message.
  /// 
  /// Debug messages are only shown in debug mode or when DEBUG_MODE is set to 'true'.
  void debug(String message) {
    if (_isDebugMode) {
      _log('DEBUG', message);
    }
  }
  
  /// Logs an informational message.
  void info(String message) {
    _log('INFO', message);
  }
  
  /// Logs a warning message.
  void warning(String message) {
    _log('WARNING', message);
  }
  
  /// Logs an error message.
  void error(String message, [Object? error, StackTrace? stackTrace]) {
    _log('ERROR', message);
    
    if (error != null) {
      debugPrint('ERROR DETAILS: $error');
    }
    
    if (stackTrace != null && _isDebugMode) {
      debugPrint('STACK TRACE: $stackTrace');
    }
  }
  
  void _log(String level, String message) {
    final timestamp = DateTime.now().toIso8601String();
    debugPrint('[$timestamp] $level: $message');
  }
}