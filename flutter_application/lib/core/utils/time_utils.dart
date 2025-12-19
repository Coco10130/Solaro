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
}
