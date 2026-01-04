abstract class ImagePickerEvent {}

class OpenImagePickerEvent extends ImagePickerEvent {
  final String person;

  OpenImagePickerEvent({required this.person});
}

class RemoveImageEvent extends ImagePickerEvent {
  final String person;

  RemoveImageEvent({required this.person});
}
