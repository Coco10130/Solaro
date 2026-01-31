import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/daily_horoscope_response_entity.dart';

enum DailyHoroscopeStateStatus { initial, loading, success, error }

class DailyHoroscopeState extends Equatable {
  final DailyHoroscopeStateStatus status;
  final String? errorMessage;
  final DailyHoroscopeResponseEntity? dailyHoroscopeResponseEntity;

  const DailyHoroscopeState({
    this.status = DailyHoroscopeStateStatus.initial,
    this.errorMessage,
    this.dailyHoroscopeResponseEntity,
  });

  DailyHoroscopeState copyWith({
    DailyHoroscopeStateStatus? status,
    String? errorMessage,
    DailyHoroscopeResponseEntity? dailyHoroscopeResponseEntity,
  }) {
    return DailyHoroscopeState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      dailyHoroscopeResponseEntity:
          dailyHoroscopeResponseEntity ?? this.dailyHoroscopeResponseEntity,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    dailyHoroscopeResponseEntity,
  ];
}
