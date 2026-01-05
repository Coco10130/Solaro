import 'package:intl/intl.dart';

class TimeUtils {
  static String to24HourFormat({
    required int hour,
    required int minute,
    required int timeFormat,
  }) {
    int convertedHour = hour;

    // Handle 12 AM → 00
    if (timeFormat == 0 && hour == 12) {
      convertedHour = 0;
    }
    // Handle PM (except 12 PM)
    else if (timeFormat == 1 && hour != 12) {
      convertedHour = hour + 12;
    }

    return '${convertedHour.toString().padLeft(2, '0')}:'
        '${minute.toString().padLeft(2, '0')}';
  }

  static String formatTimeRange(String time) {
    if (time.isEmpty) return '';

    final normalized = time.replaceAll(RegExp('[–—]'), '-');
    final parts = normalized.split('-');

    if (parts.length != 2) return time;

    final start = DateFormat('h:mm a').tryParse(parts[0].trim());
    final end = DateFormat('h:mm a').tryParse(parts[1].trim());

    if (start == null || end == null) return time;

    return '${DateFormat('h').format(start)}'
        ' - '
        '${DateFormat('h').format(end)} '
        '${DateFormat('a').format(end)}';
  }

  static int getTimezoneOffsetHours() {
    return DateTime.now().timeZoneOffset.inHours;
  }

  static String formatDateLong(String date) {
    final dt = DateTime.parse(date);
    return DateFormat('MMMM dd, yyyy').format(dt);
  }

  static String timeAgo(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';

    try {
      final dateTime = DateTime.parse(dateString);
      final now = DateTime.now();
      final diff = now.difference(dateTime);

      if (diff.inSeconds < 60) {
        return 'Just now';
      } else if (diff.inMinutes < 60) {
        return '${diff.inMinutes} min ago';
      } else if (diff.inHours < 24) {
        return '${diff.inHours} hr${diff.inHours > 1 ? 's' : ''} ago';
      } else if (diff.inDays == 1) {
        return 'Yesterday';
      } else if (diff.inDays < 7) {
        return '${diff.inDays} days ago';
      } else if (diff.inDays < 30) {
        final weeks = (diff.inDays / 7).floor();
        return '$weeks week${weeks > 1 ? 's' : ''} ago';
      } else if (diff.inDays < 365) {
        final months = (diff.inDays / 30).floor();
        return '$months month${months > 1 ? 's' : ''} ago';
      } else {
        final years = (diff.inDays / 365).floor();
        return '$years year${years > 1 ? 's' : ''} ago';
      }
    } catch (_) {
      return '';
    }
  }
}
