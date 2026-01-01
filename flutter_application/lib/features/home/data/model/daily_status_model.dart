import 'package:flutter_application/features/home/domain/entity/daily_status_entity.dart';

class LunarDayModel extends LunarDayEntity {
  LunarDayModel({
    required super.day,
    required super.description,
    required super.quality,
  });

  factory LunarDayModel.fromJson(Map<String, dynamic> json) {
    return LunarDayModel(
      day: json['day'],
      description: json['description'],
      quality: json['quality'],
    );
  }
}

class NextLunarEventModel extends NextLunarEventEntity {
  NextLunarEventModel({
    required super.daysUntil,
    required super.moonSign,
    required super.name,
  });

  factory NextLunarEventModel.fromJson(Map<String, dynamic> json) {
    return NextLunarEventModel(
      daysUntil: (json['days_until'] as num).round(),
      moonSign: json['moon_sign'],
      name: json['name'],
    );
  }
}

class LunarInfoModel extends LunarInfoEntity {
  LunarInfoModel({required super.lunarDay, required super.nextLunarEvent});

  factory LunarInfoModel.fromJson(Map<String, dynamic> json) {
    return LunarInfoModel(
      lunarDay: LunarDayModel.fromJson(json['lunar_day']),
      nextLunarEvent: NextLunarEventModel.fromJson(json['next_event']),
    );
  }
}
