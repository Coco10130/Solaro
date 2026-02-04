extension StringCasingExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  String toRoman() {
    int? number = int.tryParse(this);
    if (number == null || number <= 0) return this;

    final Map<int, String> romanMap = {
      1000: 'M',
      900: 'CM',
      500: 'D',
      400: 'CD',
      100: 'C',
      90: 'XC',
      50: 'L',
      40: 'XL',
      10: 'X',
      9: 'IX',
      8: 'VIII',
      7: 'VII',
      6: 'VI',
      5: 'V',
      4: 'IV',
      3: 'III',
      2: 'II',
      1: 'I',
    };

    String result = '';
    int remaining = number;

    romanMap.forEach((value, numeral) {
      while (remaining >= value) {
        result += numeral;
        remaining -= value;
      }
    });

    return result;
  }

  /// Converts ISO date → "Oct 13, 2003" or "Oct 13, 2003 · 13:45" if time exists
  String toReadableDate() {
    final date = DateTime.tryParse(this);
    if (date == null) return this;

    final localDate = date.toLocal(); // handle timezone correctly

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    final month = months[localDate.month - 1];
    final day = localDate.day;
    final year = localDate.year;

    String result = '$month $day, $year';

    // Only show time if it is not 00:00
    if (localDate.hour != 0 || localDate.minute != 0) {
      final hour = localDate.hour.toString().padLeft(2, '0');
      final minute = localDate.minute.toString().padLeft(2, '0');
      result += ' · $hour:$minute';
    }

    return result;
  }
}
