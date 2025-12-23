import 'package:flutter_application/features/home/domain/entities/lunar_info_entity.dart';

class LunarDayModel {
  final int day;
  final String description;
  final String quality;

  LunarDayModel({
    required this.day,
    required this.description,
    required this.quality,
  });

  factory LunarDayModel.fromJson(Map<String, dynamic> json) {
    return LunarDayModel(
      day: json['day'],
      description: json['description'],
      quality: json['quality'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'day': day, 'description': description, 'quality': quality};
  }

  LunarDayEntity toEntity() {
    return LunarDayEntity(day: day, description: description, quality: quality);
  }
}

class NextLunarEventModel {
  final int daysUntil;
  final String moonSign;
  final String name;

  NextLunarEventModel({
    required this.daysUntil,
    required this.moonSign,
    required this.name,
  });

  factory NextLunarEventModel.fromJson(Map<String, dynamic> json) {
    return NextLunarEventModel(
      daysUntil: (json['days_until'] as num).round(),
      moonSign: json['moon_sign'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'days_until': daysUntil, 'moon_sign': moonSign, 'name': name};
  }

  NextLunarEventEntity toEntity() {
    return NextLunarEventEntity(
      daysUntil: daysUntil,
      moonSign: moonSign,
      name: name,
    );
  }
}

class LunarInfoModel {
  final LunarDayModel lunarDay;
  final NextLunarEventModel nextLunarEvent;

  LunarInfoModel({required this.lunarDay, required this.nextLunarEvent});

  factory LunarInfoModel.fromJson(Map<String, dynamic> json) {
    return LunarInfoModel(
      lunarDay: LunarDayModel.fromJson(json['lunar_day']),
      nextLunarEvent: NextLunarEventModel.fromJson(json['next_event']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lunar_day': lunarDay.toJson(),
      'next_event': nextLunarEvent.toJson(),
    };
  }

  LunarInfoEntity toEntity() {
    return LunarInfoEntity(
      lunarDay: lunarDay.toEntity(),
      nextLunarEvent: nextLunarEvent.toEntity(),
    );
  }
}
