import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {
  final ImagePicker _picker = ImagePicker();

  ImagePickerBloc() : super(const ImagePickerState()) {
    on<OpenImagePickerEvent>(_openImagePicker);
    on<RemoveImageEvent>(_removeImageEvent);
  }

  Future<void> _openImagePicker(
    OpenImagePickerEvent event,
    Emitter<ImagePickerState> emit,
  ) async {
    emit(state.copyWith(status: ImagePickerStateStatus.loading));

    try {
      await Permission.photos.request();
      final XFile? file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (file == null) {
        emit(state.copyWith(status: ImagePickerStateStatus.initial));
        return;
      }

      if (event.person == "personA") {
        emit(
          state.copyWith(
            status: ImagePickerStateStatus.success,
            personAPicture: file.path,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: ImagePickerStateStatus.success,
            personBPicture: file.path,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: ImagePickerStateStatus.failed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _removeImageEvent(
    RemoveImageEvent event,
    Emitter<ImagePickerState> emit,
  ) {
    if (event.person == "personA") {
      emit(state.copyWith(clearPersonAPicture: true));
    } else {
      emit(state.copyWith(clearPersonBPicture: true));
    }
  }
}
