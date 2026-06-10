abstract class ImagePickerEvent {}

class OpenImagePickerEvent extends ImagePickerEvent {
  final String picture;

  OpenImagePickerEvent({required this.picture});
}

class RemoveImageEvent extends ImagePickerEvent {
  final String person;

  RemoveImageEvent({required this.person});
}
