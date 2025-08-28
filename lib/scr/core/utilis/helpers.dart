import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:flutter/widgets.dart' as fw;
/// A utility class with various helper methods
class Helpers {
  /// Private constructor to prevent instantiation
  Helpers._();

  /// Generates a random alphanumeric string of the specified [length]
  static String generateRandomString(int length) {
    final random = Random();
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    return String.fromCharCodes(
      Iterable.generate(
        length,
            (_) => chars.codeUnitAt(random.nextInt(chars.length)),
      ),
    );
  }

  /// Generates a random numeric string of the specified [length]
  static String generateRandomNumericString(int length) {
    final random = Random();
    const chars = '0123456789';
    return String.fromCharCodes(
      Iterable.generate(
        length,
            (_) => chars.codeUnitAt(random.nextInt(chars.length)),
      ),
    );
  }

  /// Formats a number with thousands separators
  static String formatNumber(num number, {int decimalPlaces = 2}) {
    return NumberFormat.decimalPattern().format(number);
  }

  /// Formats currency amount
  static String formatCurrency(num amount,
      {String symbol = '\$', int decimalPlaces = 2}) {
    return NumberFormat.currency(
      symbol: symbol,
      decimalDigits: decimalPlaces,
    ).format(amount);
  }

  /// Formats a date with the specified format
  static String formatDate(DateTime date, {String format = 'yyyy-MM-dd'}) {
    return DateFormat(format).format(date);
  }

  /// Parses a date string with the specified format
  static DateTime? parseDate(String dateString,
      {String format = 'yyyy-MM-dd'}) {
    try {
      return DateFormat(format).parse(dateString);
    } catch (_) {
      return null;
    }
  }

  /// Calculates the percentage of [value] relative to [total]
  static double calculatePercentage(double value, double total) {
    if (total == 0) return 0;
    return (value / total) * 100;
  }

  /// Converts a hexadecimal color string to a Color object
  static Color hexToColor(String hexString) {
    try {
      hexString = hexString.replaceAll('#', '');
      if (hexString.length == 6) {
        hexString = 'FF$hexString';
      }
      final hex = int.parse(hexString, radix: 16);
      return Color(hex);
    } catch (_) {
      return Colors.black;
    }
  }

  /// Converts a Color object to a hexadecimal string
  static String colorToHex(Color color) {
    return '#${color.value.toRadixString(16).padLeft(8, '0')}';
  }

  /// Debounces a function call
  static Function debounce(Function func, Duration delay) {
    Timer? timer;
    return () {
      timer?.cancel();
      timer = Timer(delay, () => func());
    };
  }

  /// Throttles a function call
  static Function throttle(Function func, Duration delay) {
    Timer? timer;
    return () {
      if (timer == null || !timer!.isActive) {
        func();
        timer = Timer(delay, () => timer = null);
      }
    };
  }

  /// Deep copies a JSON-serializable object
  static dynamic deepCopy(dynamic object) {
    return json.decode(json.encode(object));
  }

  /// Checks if two JSON-serializable objects are deeply equal
  static bool deepEquals(dynamic a, dynamic b) {
    return json.encode(a) == json.encode(b);
  }

  /// Measures the text size for the given text style and constraints
  // static Size measureText(
  //     String text,
  //     TextStyle style, {
  //       double maxWidth = double.infinity,
  //       int maxLines = 1,
  //       TextDirection? textDirection,
  //     }) {
  //   final textPainter = TextPainter(
  //     text: TextSpan(text: text, style: style),
  //     textDirection: textDirection ?? TextDirection.LTR, // ✅ fine now
  //     maxLines: maxLines,
  //   )..layout(maxWidth: maxWidth);
  //
  //   return textPainter.size;
  // }

  /// Copies text to clipboard
  static Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  /// Reads text from clipboard
  static Future<String> readFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    return data?.text ?? '';
  }


  /// Creates a file size string in human-readable format
  static String formatFileSize(int bytes, {int decimals = 2}) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'];
    final i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  /// Gets the file extension from a file path
  static String getFileExtension(String path) {
    return path
        .split('.')
        .last
        .toLowerCase();
  }

  /// Gets the file name from a file path without extension
  static String getFileNameWithoutExtension(String path) {
    return path
        .split('/')
        .last
        .split('.')
        .first;
  }

  /// Creates a data URI from text and mime type
  static String createDataUri(String text, {String mimeType = 'text/plain'}) {
    return 'data:$mimeType;base64,${base64Encode(utf8.encode(text))}';
  }

  /// Extracts text from a data URI
  static String extractTextFromDataUri(String dataUri) {
    try {
      final commaIndex = dataUri.indexOf(',');
      if (commaIndex == -1) return '';

      final base64Data = dataUri.substring(commaIndex + 1);
      return utf8.decode(base64Decode(base64Data));
    } catch (_) {
      return '';
    }
  }

  /// Calculates the distance between two geographic points in kilometers
  static double calculateDistance(double lat1,
      double lon1,
      double lat2,
      double lon2,) {
    const earthRadius = 6371; // Earth's radius in kilometers

    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  static double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  /// Creates a gradient color list between two colors
  static List<Color> createGradientColors(Color startColor, Color endColor,
      int steps) {
    final colors = <Color>[];
    for (var i = 0; i < steps; i++) {
      final ratio = i / (steps - 1);
      colors.add(Color.lerp(startColor, endColor, ratio)!);
    }
    return colors;
  }

  /// Calculates the contrast ratio between two colors
  static double calculateContrastRatio(Color color1, Color color2) {
    final luminance1 = _calculateRelativeLuminance(color1);
    final luminance2 = _calculateRelativeLuminance(color2);

    final lighter = max(luminance1, luminance2);
    final darker = min(luminance1, luminance2);

    return (lighter + 0.05) / (darker + 0.05);
  }

  static double _calculateRelativeLuminance(Color color) {
    final r = color.red / 255;
    final g = color.green / 255;
    final b = color.blue / 255;

    final rs = r <= 0.03928 ? r / 12.92 : pow((r + 0.055) / 1.055, 2.4);
    final gs = g <= 0.03928 ? g / 12.92 : pow((g + 0.055) / 1.055, 2.4);
    final bs = b <= 0.03928 ? b / 12.92 : pow((b + 0.055) / 1.055, 2.4);

    return 0.2126 * rs + 0.7152 * gs + 0.0722 * bs;
  }

  /// Checks if text should use light color on the given background color
  static bool shouldUseLightText(Color backgroundColor) {
    final luminance = _calculateRelativeLuminance(backgroundColor);
    return luminance < 0.5;
  }

  /// Creates a shimmer gradient
  static Shader createShimmerGradient(Rect rect, Color baseColor,
      Color highlightColor) {
    return LinearGradient(
      colors: [baseColor, highlightColor, baseColor],
      stops: const [0.0, 0.5, 1.0],
      begin: Alignment(-1.0 + (rect.left / rect.width) * 2, 0.0),
      end: Alignment(1.0 + (rect.right / rect.width) * 2, 0.0),

      tileMode: TileMode.clamp,
    ).createShader(rect);
  }

  /// Creates a hash code from a string
  static int hashString(String text) {
    var hash = 0;
    for (var i = 0; i < text.length; i++) {
      hash = text.codeUnitAt(i) + ((hash << 5) - hash);
    }
    return hash;
  }

  /// Creates a color from a hash code
  static Color colorFromHash(int hashCode) {
    return Color(hashCode & 0xFFFFFF).withOpacity(1.0);
  }

  /// Creates a color from a string
  static Color colorFromString(String text) {
    return colorFromHash(hashString(text));
  }

  /// Sanitizes a string for use in file names
  static String sanitizeFileName(String name) {
    return name.replaceAll(RegExp(r'[^a-zA-Z0-9_\-\.]'), '_');
  }

  /// Creates a unique identifier
  static String createUniqueId({String prefix = ''}) {
    final timestamp = DateTime
        .now()
        .millisecondsSinceEpoch;
    final random = Random().nextInt(999999);
    return '${prefix}${timestamp}_$random';
  }

  /// Parses a query string into a map
  static Map<String, String> parseQueryString(String query) {
    final params = <String, String>{};
    final pairs = query.split('&');

    for (final pair in pairs) {
      final keyValue = pair.split('=');
      if (keyValue.length == 2) {
        params[Uri.decodeComponent(keyValue[0])] =
            Uri.decodeComponent(keyValue[1]);
      }
    }

    return params;
  }

  /// Builds a query string from a map
  static String buildQueryString(Map<String, dynamic> params) {
    final query = params.entries
        .where((entry) => entry.value != null)
        .map((entry) => '${Uri.encodeComponent(entry.key)}=${Uri
        .encodeComponent(entry.value.toString())}')
        .join('&');

    return query;
  }

  /// Delays execution for the specified duration
  static Future<void> delay(Duration duration) {
    return Future.delayed(duration);
  }
}