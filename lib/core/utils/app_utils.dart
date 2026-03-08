import 'package:intl/intl.dart';

/// Utility helpers used across the application
class AppUtils {
  AppUtils._();

  /// Format time from DateTime
  static String formatTime(DateTime dateTime) {
    return DateFormat('hh:mm a').format(dateTime);
  }

  /// Format time from string "HH:mm"
  static String formatTimeString(String time24) {
    try {
      final parts = time24.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final dt = DateTime(2024, 1, 1, hour, minute);
      return DateFormat('hh:mm a').format(dt);
    } catch (_) {
      return time24;
    }
  }

  /// Format date
  static String formatDate(DateTime dateTime) {
    return DateFormat('dd MMM yyyy').format(dateTime);
  }

  /// Format date short
  static String formatDateShort(DateTime dateTime) {
    return DateFormat('dd MMM').format(dateTime);
  }

  /// Format date relative
  static String formatRelativeDate(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return formatDate(dateTime);
  }

  /// Calculate time difference in minutes
  static int minutesDifference(String time1, String time2) {
    try {
      final parts1 = time1.split(':');
      final parts2 = time2.split(':');
      final t1 = int.parse(parts1[0]) * 60 + int.parse(parts1[1]);
      final t2 = int.parse(parts2[0]) * 60 + int.parse(parts2[1]);
      return (t2 - t1).abs();
    } catch (_) {
      return 0;
    }
  }

  /// Get minutes until a time string from now
  static int minutesUntil(String time24) {
    try {
      final parts = time24.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final now = DateTime.now();
      final target = DateTime(now.year, now.month, now.day, hour, minute);
      final diff = target.difference(now).inMinutes;
      return diff;
    } catch (_) {
      return 0;
    }
  }

  /// Validate email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Validate password
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  /// Validate phone
  static bool isValidPhone(String phone) {
    return RegExp(r'^\+?[\d]{10,13}$').hasMatch(phone);
  }

  /// Format currency
  static String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(symbol: '₹', decimalDigits: 0);
    return formatter.format(amount);
  }

  /// Format distance
  static String formatDistance(double distanceInMeters) {
    if (distanceInMeters < 1000) {
      return '${distanceInMeters.toInt()} m';
    }
    return '${(distanceInMeters / 1000).toStringAsFixed(1)} km';
  }

  /// Get greeting message based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 5) return 'Assalamu Alaikum';
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    if (hour < 21) return 'Good Evening';
    return 'Assalamu Alaikum';
  }

  /// Get current prayer name based on time
  static String getCurrentPrayer() {
    final hour = DateTime.now().hour;
    if (hour < 5) return 'Tahajjud';
    if (hour < 7) return 'Fajr';
    if (hour < 12) return 'Dhuhr';
    if (hour < 16) return 'Asr';
    if (hour < 19) return 'Maghrib';
    return 'Isha';
  }

  /// Generate avatar text from name
  static String getInitials(String name) {
    if (name.isEmpty) return '?';
    final words = name.trim().split(' ');
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    return words[0][0].toUpperCase();
  }
}
