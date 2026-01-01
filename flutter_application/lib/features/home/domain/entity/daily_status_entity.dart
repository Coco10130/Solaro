class LunarDayEntity {
  final int day;
  final String description;
  final String quality;

  LunarDayEntity({
    required this.day,
    required this.description,
    required this.quality,
  });
}

class NextLunarEventEntity {
  final int daysUntil;
  final String moonSign;
  final String name;

  NextLunarEventEntity({
    required this.daysUntil,
    required this.moonSign,
    required this.name,
  });

  String get daysUntilText {
    if (daysUntil == 1) {
      return "in 1 day";
    }

    return "in $daysUntil days";
  }
}

class LunarInfoEntity {
  final LunarDayEntity lunarDay;
  final NextLunarEventEntity nextLunarEvent;

  LunarInfoEntity({required this.lunarDay, required this.nextLunarEvent});
}
