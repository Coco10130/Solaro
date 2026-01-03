import 'package:equatable/equatable.dart';

enum ImagePickerStateStatus { initial, loading, success, failed }

class ImagePickerState extends Equatable {
  final ImagePickerStateStatus status;
  final String? personAPicture;
  final String? errorMessage;

  const ImagePickerState({
    this.status = ImagePickerStateStatus.initial,
    this.personAPicture,
    this.errorMessage,
  });

  ImagePickerState copyWith({
    ImagePickerStateStatus? status,
    String? personAPicture,
    String? errorMessage,
    bool clearPersonAPicture = false,
  }) {
    return ImagePickerState(
      status: status ?? this.status,
      personAPicture: clearPersonAPicture
          ? null
          : personAPicture ?? this.personAPicture,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, personAPicture, errorMessage];
}
