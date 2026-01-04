import 'package:equatable/equatable.dart';

enum ImagePickerStateStatus { initial, loading, success, failed }

class ImagePickerState extends Equatable {
  final ImagePickerStateStatus status;
  final String? personAPicture;
  final String? personBPicture;
  final String? errorMessage;

  const ImagePickerState({
    this.status = ImagePickerStateStatus.initial,
    this.personAPicture,
    this.personBPicture,
    this.errorMessage,
  });

  ImagePickerState copyWith({
    ImagePickerStateStatus? status,
    String? personAPicture,
    String? personBPicture,
    String? errorMessage,
    bool clearPersonAPicture = false,
    bool clearPersonBPicture = false,
  }) {
    return ImagePickerState(
      status: status ?? this.status,
      personAPicture: clearPersonAPicture
          ? null
          : personAPicture ?? this.personAPicture,
      personBPicture: clearPersonBPicture
          ? null
          : personBPicture ?? this.personBPicture,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    personAPicture,
    personBPicture,
    errorMessage,
  ];
}
