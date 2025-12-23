class LunarDayEntity {
  final int day;
  final String description;
  final String quality;

  LunarDayEntity({
    required this.day,
    required this.description,
    required this.quality,
  });

  factory LunarDayEntity.fallback() {
    return LunarDayEntity(
      day: 1,
      description: "Loading...",
      quality: "Loading...",
    );
  }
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

  factory NextLunarEventEntity.fallback() {
    return NextLunarEventEntity(
      daysUntil: 0,
      moonSign: "Loading...",
      name: "Loading...",
    );
  }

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

  factory LunarInfoEntity.fallback() {
    return LunarInfoEntity(
      lunarDay: LunarDayEntity.fallback(),
      nextLunarEvent: NextLunarEventEntity.fallback(),
    );
  }
}
