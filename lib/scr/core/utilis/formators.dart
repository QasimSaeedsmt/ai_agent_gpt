import 'package:intl/intl.dart';
import 'dart:math';

class Formatters {
  static String formatCurrency(double amount, {String symbol = '\$', int decimalDigits = 2}) {
    return NumberFormat.currency(
      symbol: symbol,
      decimalDigits: decimalDigits,
    ).format(amount);
  }

  static String formatDate(DateTime date, {String format = 'yyyy-MM-dd'}) {
    return DateFormat(format).format(date);
  }

  static String formatTime(DateTime time, {String format = 'HH:mm'}) {
    return DateFormat(format).format(time);
  }

  static String formatDateTime(DateTime dateTime, {String format = 'yyyy-MM-dd HH:mm'}) {
    return DateFormat(format).format(dateTime);
  }

  static String formatPhoneNumber(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    if (cleaned.startsWith('+')) {
      if (cleaned.length == 12) {
        return '+${cleaned.substring(1, 4)} ${cleaned.substring(4, 7)} ${cleaned.substring(7, 9)} ${cleaned.substring(9)}';
      } else if (cleaned.length == 11) {
        return '+${cleaned.substring(1, 3)} ${cleaned.substring(3, 6)} ${cleaned.substring(6, 8)} ${cleaned.substring(8)}';
      }
    } else {
      if (cleaned.length == 10) {
        return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
      } else if (cleaned.length == 11) {
        return '(${cleaned.substring(0, 4)}) ${cleaned.substring(4, 7)}-${cleaned.substring(7)}';
      }
    }

    return phoneNumber;
  }

  static String formatCreditCard(String cardNumber) {
    final cleaned = cardNumber.replaceAll(RegExp(r'[^\d]'), '');

    if (cleaned.length <= 4) {
      return cleaned;
    }

    final lastFour = cleaned.substring(cleaned.length - 4);
    final masked = '*' * (cleaned.length - 4);

    return '$masked$lastFour';
  }

  static String formatSocialSecurity(String ssn) {
    final cleaned = ssn.replaceAll(RegExp(r'[^\d]'), '');

    if (cleaned.length != 9) {
      return ssn;
    }

    return '${cleaned.substring(0, 3)}-${cleaned.substring(3, 5)}-${cleaned.substring(5)}';
  }

  static String formatFileSize(int bytes, {int decimals = 2}) {
    if (bytes <= 0) return '0 B';

    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'];
    final i = (log(bytes) / log(1024)).floor();

    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  static String formatPercentage(double value, {int decimals = 2}) {
    return '${(value * 100).toStringAsFixed(decimals)}%';
  }

  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  static String formatName(String name) {
    if (name.isEmpty) return name;

    final words = name.split(' ').where((word) => word.isNotEmpty).toList();
    final formattedWords = words.map((word) {
      if (word.length == 1) return word.toUpperCase();
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).toList();

    return formattedWords.join(' ');
  }

  static String formatAddress({
    required String street,
    required String city,
    required String state,
    required String zipCode,
    String? country,
  }) {
    final addressParts = [street, '$city, $state $zipCode'];
    if (country != null && country.isNotEmpty) {
      addressParts.add(country);
    }
    return addressParts.join('\n');
  }

  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final username = parts[0];
    final domain = parts[1];

    if (username.length <= 2) {
      return '${'*' * username.length}@$domain';
    }

    final firstChar = username[0];
    final lastChar = username[username.length - 1];
    final masked = '*' * (username.length - 2);

    return '$firstChar$masked$lastChar@$domain';
  }

  static String formatList(List<String> items, {String separator = ', '}) {
    return items.join(separator);
  }

  static String truncateText(String text, {int maxLength = 100, String ellipsis = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}$ellipsis';
  }

  static String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String removeExtraSpaces(String text) {
    return text.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static String formatNumberWithCommas(int number) {
    return NumberFormat('#,###').format(number);
  }

  static String formatDecimalWithCommas(double number, {int decimalDigits = 2}) {
    return NumberFormat('#,##0.${'0' * decimalDigits}').format(number);
  }
}