part of 'utils.dart';

/// Extension methods for [String] class
extension StringExtensions on String {
  /// Checks if the string is a valid email format
  bool get isEmailValid => RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  ).hasMatch(this);

  /// Checks if the string is a valid phone number format
  bool get isPhoneValid => RegExp(
    r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-\s\./0-9]*$',
  ).hasMatch(this);

  /// Capitalizes the first letter of the string
  String get capitalizeFirst {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Converts the string to title case
  String get toTitleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalizeFirst).join(' ');
  }

  /// Truncates the string to the specified [maxLength] and adds an ellipsis if truncated
  String truncateWithEllipsis(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }

  /// Checks if the string is null or empty
  bool get isNullOrEmpty => isEmpty;

  /// Checks if the string is not null and not empty
  bool get isNotNullOrEmpty => !isNullOrEmpty;

  /// Removes all whitespace from the string
  String get removeAllWhitespace => replaceAll(RegExp(r'\s+'), '');

  /// Parses the string to int, returns null if parsing fails
  int? toIntOrNull() {
    return int.tryParse(this);
  }

  /// Parses the string to double, returns null if parsing fails
  double? toDoubleOrNull() {
    return double.tryParse(this);
  }

  /// Checks if the string contains only digits
  bool get isNumeric => RegExp(r'^-?[0-9]+$').hasMatch(this);

  /// Returns the string with the first [n] characters
  String firstChars(int n) {
    if (length <= n) return this;
    return substring(0, n);
  }

  /// Returns the string with the last [n] characters
  String lastChars(int n) {
    if (length <= n) return this;
    return substring(length - n);
  }

  /// Masks the string for sensitive data display (e.g., credit cards, phone numbers)
  String mask({int start = 0, int end = 0, String maskChar = '*'}) {
    if (isEmpty) return this;
    if (start + end >= length) return maskChar * length;

    final startStr = substring(0, start);
    final endStr = substring(length - end);
    final maskedLength = length - start - end;

    return '$startStr${maskChar * maskedLength}$endStr';
  }

  /// Converts snake_case to camelCase
  String get snakeToCamelCase {
    if (!contains('_')) return this;
    return split('_').map((word) => word.capitalizeFirst).join();
  }

  /// Converts camelCase to snake_case
  String get camelToSnakeCase {
    return replaceAllMapped(RegExp(r'[A-Z]'), (match) => '_${match.group(0)!.toLowerCase()}').toLowerCase();
  }

  /// Checks if the string is a valid URL
  bool get isUrlValid => RegExp(
    r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$',
  ).hasMatch(this);

  /// Extracts domain from URL string
  String? get extractDomain {
    if (!isUrlValid) return null;
    try {
      final uri = Uri.parse(this);
      return uri.host;
    } catch (_) {
      return null;
    }
  }

  /// Counts the number of words in the string
  int get wordCount {
    if (isEmpty) return 0;
    return split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;
  }

  /// Reverses the string
  String get reversed {
    if (isEmpty) return this;
    return split('').reversed.join();
  }

  /// Wraps the string with the specified [prefix] and [suffix]
  String wrapWith({String prefix = '', String suffix = ''}) {
    return '$prefix$this$suffix';
  }

  /// Checks if the string contains any of the provided substrings
  bool containsAny(Iterable<String> substrings) {
    for (final substring in substrings) {
      if (contains(substring)) return true;
    }
    return false;
  }

  /// Checks if the string contains all of the provided substrings
  bool containsAll(Iterable<String> substrings) {
    for (final substring in substrings) {
      if (!contains(substring)) return false;
    }
    return true;
  }

  /// Removes the specified [prefix] from the string if it exists
  String removePrefix(String prefix) {
    if (startsWith(prefix)) {
      return substring(prefix.length);
    }
    return this;
  }

  /// Removes the specified [suffix] from the string if it exists
  String removeSuffix(String suffix) {
    if (endsWith(suffix)) {
      return substring(0, length - suffix.length);
    }
    return this;
  }

  /// Returns the string with only the first occurrence of [pattern] replaced
  String replaceFirst(String pattern, String replacement) {
    final index = indexOf(pattern);
    if (index == -1) return this;
    return '${substring(0, index)}$replacement${substring(index + pattern.length)}';
  }

  /// Returns the string with only the last occurrence of [pattern] replaced
  String replaceLast(String pattern, String replacement) {
    final index = lastIndexOf(pattern);
    if (index == -1) return this;
    return '${substring(0, index)}$replacement${substring(index + pattern.length)}';
  }

  /// Converts the string to a slug format (lowercase, hyphen-separated)
  String get toSlug {
    return toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
  }

  /// Checks if the string is a palindrome
  bool get isPalindrome {
    if (isEmpty) return false;
    final cleanString = toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleanString == cleanString.reversed;
  }

  /// Returns the Levenshtein distance between this string and [other]
  int levenshteinDistance(String other) {
    if (isEmpty) return other.length;
    if (other.isEmpty) return length;

    final matrix = List.generate(length + 1, (i) => List.filled(other.length + 1, 0));

    for (var i = 0; i <= length; i++) {
      matrix[i][0] = i;
    }
    for (var j = 0; j <= other.length; j++) {
      matrix[0][j] = j;
    }

    for (var i = 1; i <= length; i++) {
      for (var j = 1; j <= other.length; j++) {
        final cost = this[i - 1] == other[j - 1] ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1, // deletion
          matrix[i][j - 1] + 1, // insertion
          matrix[i - 1][j - 1] + cost, // substitution
        ].reduce((a, b) => a < b ? a : b);
      }
    }

    return matrix[length][other.length];
  }

  /// Returns the similarity percentage between this string and [other]
  double similarityPercentage(String other) {
    final maxLength = length > other.length ? length : other.length;
    if (maxLength == 0) return 100.0;

    final distance = levenshteinDistance(other);
    return (1 - distance / maxLength) * 100;
  }
}

/// Extension methods for [DateTime] class
extension DateTimeExtensions on DateTime {
  /// Checks if the date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Checks if the date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  /// Checks if the date is tomorrow
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  /// Checks if the date is in the past
  bool get isPast => isBefore(DateTime.now());

  /// Checks if the date is in the future
  bool get isFuture => isAfter(DateTime.now());

  /// Returns the start of the day (00:00:00.000)
  DateTime get startOfDay => DateTime(year, month, day);

  /// Returns the end of the day (23:59:59.999)
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  /// Returns the start of the week (Monday)
  DateTime get startOfWeek {
    final difference = weekday - DateTime.monday;
    return subtract(Duration(days: difference)).startOfDay;
  }

  /// Returns the end of the week (Sunday)
  DateTime get endOfWeek {
    final difference = DateTime.sunday - weekday;
    return add(Duration(days: difference)).endOfDay;
  }

  /// Returns the start of the month
  DateTime get startOfMonth => DateTime(year, month, 1);

  /// Returns the end of the month
  DateTime get endOfMonth => DateTime(year, month + 1, 0).endOfDay;

  /// Returns the start of the year
  DateTime get startOfYear => DateTime(year, 1, 1);

  /// Returns the end of the year
  DateTime get endOfYear => DateTime(year, 12, 31).endOfDay;

  /// Returns the age based on the date
  int get age {
    final now = DateTime.now();
    var age = now.year - year;
    if (now.month < month || (now.month == month && now.day < day)) {
      age--;
    }
    return age;
  }

  /// Returns the difference in days between this date and [other]
  int differenceInDays(DateTime other) {
    final start = startOfDay;
    final end = other.startOfDay;
    return (end.difference(start).inHours / 24).round();
  }

  /// Returns the difference in weeks between this date and [other]
  int differenceInWeeks(DateTime other) {
    return (differenceInDays(other) / 7).floor();
  }

  /// Returns the difference in months between this date and [other]
  int differenceInMonths(DateTime other) {
    return (year - other.year) * 12 + month - other.month;
  }

  /// Returns the difference in years between this date and [other]
  int differenceInYears(DateTime other) {
    return year - other.year;
  }

  /// Returns a formatted string representation of the date
  String format(String format) {
    var formatted = format;

    formatted = formatted.replaceAll('yyyy', year.toString().padLeft(4, '0'));
    formatted = formatted.replaceAll('yy', year.toString().substring(2));
    formatted = formatted.replaceAll('MM', month.toString().padLeft(2, '0'));
    formatted = formatted.replaceAll('M', month.toString());
    formatted = formatted.replaceAll('dd', day.toString().padLeft(2, '0'));
    formatted = formatted.replaceAll('d', day.toString());
    formatted = formatted.replaceAll('HH', hour.toString().padLeft(2, '0'));
    formatted = formatted.replaceAll('H', hour.toString());
    formatted = formatted.replaceAll('hh', (hour % 12 == 0 ? 12 : hour % 12).toString().padLeft(2, '0'));
    formatted = formatted.replaceAll('h', (hour % 12 == 0 ? 12 : hour % 12).toString());
    formatted = formatted.replaceAll('mm', minute.toString().padLeft(2, '0'));
    formatted = formatted.replaceAll('m', minute.toString());
    formatted = formatted.replaceAll('ss', second.toString().padLeft(2, '0'));
    formatted = formatted.replaceAll('s', second.toString());
    formatted = formatted.replaceAll('a', hour < 12 ? 'AM' : 'PM');

    return formatted;
  }

  /// Returns a relative time string (e.g., "2 hours ago", "in 3 days")
  String get relativeTime {
    final now = DateTime.now();
    final difference = this.difference(now);

    if (difference.inSeconds.abs() < 60) {
      return difference.inSeconds < 0 ? '${difference.inSeconds.abs()} seconds ago' : 'in ${difference.inSeconds} seconds';
    } else if (difference.inMinutes.abs() < 60) {
      return difference.inMinutes < 0 ? '${difference.inMinutes.abs()} minutes ago' : 'in ${difference.inMinutes} minutes';
    } else if (difference.inHours.abs() < 24) {
      return difference.inHours < 0 ? '${difference.inHours.abs()} hours ago' : 'in ${difference.inHours} hours';
    } else if (difference.inDays.abs() < 7) {
      return difference.inDays < 0 ? '${difference.inDays.abs()} days ago' : 'in ${difference.inDays} days';
    } else if (difference.inDays.abs() < 30) {
      final weeks = (difference.inDays.abs() / 7).floor();
      return difference.inDays < 0 ? '$weeks weeks ago' : 'in $weeks weeks';
    } else if (difference.inDays.abs() < 365) {
      final months = (difference.inDays.abs() / 30).floor();
      return difference.inDays < 0 ? '$months months ago' : 'in $months months';
    } else {
      final years = (difference.inDays.abs() / 365).floor();
      return difference.inDays < 0 ? '$years years ago' : 'in $years years';
    }
  }

  /// Returns whether this date is between [start] and [end] (inclusive)
  bool isBetween(DateTime start, DateTime end) {
    return isAfter(start) && isBefore(end) || isAtSameMomentAs(start) || isAtSameMomentAs(end);
  }

  /// Returns the quarter of the year (1-4)
  int get quarter {
    return ((month - 1) / 3).floor() + 1;
  }

  /// Returns the week of the year (1-53)
  int get weekOfYear {
    final firstDayOfYear = DateTime(year, 1, 1);
    final firstMonday = firstDayOfYear.weekday <= DateTime.monday
        ? firstDayOfYear.subtract(Duration(days: firstDayOfYear.weekday - DateTime.monday))
        : firstDayOfYear.add(Duration(days: DateTime.monday - firstDayOfYear.weekday));

    if (isBefore(firstMonday)) {
      return DateTime(year - 1, 12, 28).weekOfYear;
    }

    final diff = difference(firstMonday);
    return (diff.inDays / 7).floor() + 1;
  }

  /// Adds a specific duration to the date
  DateTime addDuration({int years = 0, int months = 0, int days = 0, int hours = 0, int minutes = 0, int seconds = 0}) {
    return DateTime(
      year + years,
      month + months,
      day + days,
      hour + hours,
      minute + minutes,
      second + seconds,
    );
  }

  /// Subtracts a specific duration from the date
  DateTime subtractDuration({int years = 0, int months = 0, int days = 0, int hours = 0, int minutes = 0, int seconds = 0}) {
    return DateTime(
      year - years,
      month - months,
      day - days,
      hour - hours,
      minute - minutes,
      second - seconds,
    );
  }

  /// Returns the date as a Unix timestamp (seconds since epoch)
  int get unixTimestamp => (millisecondsSinceEpoch / 1000).floor();

  /// Creates a DateTime from a Unix timestamp
  static DateTime fromUnixTimestamp(int timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  }

  /// Returns the number of days in the month
  int get daysInMonth {
    return DateTime(year, month + 1, 0).day;
  }

  /// Returns whether the year is a leap year
  bool get isLeapYear {
    return (year % 4 == 0) && ((year % 100 != 0) || (year % 400 == 0));
  }

  /// Returns the next occurrence of the specified weekday
  DateTime nextWeekday(int weekday) {
    var result = add(const Duration(days: 1));
    while (result.weekday != weekday) {
      result = result.add(const Duration(days: 1));
    }
    return result;
  }

  /// Returns the previous occurrence of the specified weekday
  DateTime previousWeekday(int weekday) {
    var result = subtract(const Duration(days: 1));
    while (result.weekday != weekday) {
      result = result.subtract(const Duration(days: 1));
    }
    return result;
  }

  /// Returns the date as an ISO 8601 string
  String get toIso8601String => toUtc().toIso8601String();

  /// Creates a DateTime from an ISO 8601 string
  static DateTime fromIso8601String(String isoString) {
    return DateTime.parse(isoString).toLocal();
  }

  /// Returns whether the date is a weekend (Saturday or Sunday)
  bool get isWeekend {
    return weekday == DateTime.saturday || weekday == DateTime.sunday;
  }

  /// Returns whether the date is a weekday (Monday to Friday)
  bool get isWeekday {
    return !isWeekend;
  }

  /// Returns the date in UTC timezone
  DateTime get toUTC {
    return DateTime.utc(year, month, day, hour, minute, second, millisecond, microsecond);
  }

  /// Returns the date in local timezone
  DateTime get toLocal {
    return DateTime(year, month, day, hour, minute, second, millisecond, microsecond);
  }
}

/// Extension methods for [Duration] class
extension DurationExtensions on Duration {
  /// Returns the duration in a human-readable format
  String get humanReadable {
    if (inDays > 0) {
      return '$inDays ${inDays == 1 ? 'day' : 'days'}';
    } else if (inHours > 0) {
      return '$inHours ${inHours == 1 ? 'hour' : 'hours'}';
    } else if (inMinutes > 0) {
      return '$inMinutes ${inMinutes == 1 ? 'minute' : 'minutes'}';
    } else if (inSeconds > 0) {
      return '$inSeconds ${inSeconds == 1 ? 'second' : 'seconds'}';
    } else {
      return '0 seconds';
    }
  }

  /// Returns the duration in a precise human-readable format
  String get humanReadablePrecise {
    final days = inDays;
    final hours = inHours.remainder(24);
    final minutes = inMinutes.remainder(60);
    final seconds = inSeconds.remainder(60);

    final parts = <String>[];
    if (days > 0) parts.add('$days ${days == 1 ? 'day' : 'days'}');
    if (hours > 0) parts.add('$hours ${hours == 1 ? 'hour' : 'hours'}');
    if (minutes > 0) parts.add('$minutes ${minutes == 1 ? 'minute' : 'minutes'}');
    if (seconds > 0 || parts.isEmpty) parts.add('$seconds ${seconds == 1 ? 'second' : 'seconds'}');

    return parts.join(', ');
  }

  /// Returns the duration in total weeks
  double get inWeeks => inDays / 7;

  /// Returns the duration in total months (approximate)
  double get inMonths => inDays / 30;

  /// Returns the duration in total years (approximate)
  double get inYears => inDays / 365;

  /// Adds another duration to this duration
  Duration operator +(Duration other) {
    return Duration(
      microseconds: inMicroseconds + other.inMicroseconds,
    );
  }

  /// Subtracts another duration from this duration
  Duration operator -(Duration other) {
    return Duration(
      microseconds: inMicroseconds - other.inMicroseconds,
    );
  }

  /// Multiplies the duration by a factor
  Duration operator *(num factor) {
    return Duration(
      microseconds: (inMicroseconds * factor).round(),
    );
  }

  /// Divides the duration by a factor
  Duration operator /(num divisor) {
    return Duration(
      microseconds: (inMicroseconds / divisor).round(),
    );
  }

  /// Returns whether this duration is longer than [other]
  bool isLongerThan(Duration other) {
    return compareTo(other) > 0;
  }

  /// Returns whether this duration is shorter than [other]
  bool isShorterThan(Duration other) {
    return compareTo(other) < 0;
  }

  /// Returns the duration as a string in HH:MM:SS format
  String toHmsString() {
    final hours = inHours.remainder(24).toString().padLeft(2, '0');
    final minutes = inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  /// Returns the duration as a string in MM:SS format
  String toMsString() {
    final minutes = inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Creates a duration from a number of weeks
  static Duration fromWeeks(double weeks) {
    return Duration(microseconds: (weeks * 7 * 24 * 60 * 60 * 1000000).round());
  }

  /// Creates a duration from a number of months (approximate)
  static Duration fromMonths(double months) {
    return Duration(microseconds: (months * 30 * 24 * 60 * 60 * 1000000).round());
  }

  /// Creates a duration from a number of years (approximate)
  static Duration fromYears(double years) {
    return Duration(microseconds: (years * 365 * 24 * 60 * 60 * 1000000).round());
  }
}
