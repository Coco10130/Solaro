import 'package:equatable/equatable.dart';

enum ImagePickerStateStatus { initial, loading, success, failed }

class ImagePickerState extends Equatable {
  final ImagePickerStateStatus status;
  final String? picture;
  final String? errorMessage;

  const ImagePickerState({
    this.status = ImagePickerStateStatus.initial,
    this.picture,
    this.errorMessage,
  });

  ImagePickerState copyWith({
    ImagePickerStateStatus? status,
    String? picture,
    String? errorMessage,
  }) {
    return ImagePickerState(
      status: status ?? this.status,
      picture: picture ?? this.picture,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, picture, errorMessage];
}
