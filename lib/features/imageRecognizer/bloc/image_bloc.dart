import 'dart:io';

import 'package:aiforme/features/imageRecognizer/bloc/image_event.dart';
import 'package:aiforme/features/imageRecognizer/bloc/image_state.dart';
import 'package:aiforme/features/imageRecognizer/data/image_service.dart';
import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  final ImagePicker picker = ImagePicker();

  File? selectedImage;

  ImageBloc() : super(ImageInitial()) {
    on<PickImageEvent>(_pickImage);
    on<GenerateCaptionEvent>(_generateCaption);
    on<ClearImageEvent>((event, emit) {
      selectedImage = null;
      emit(ImageInitial());
    });
  }

  Future<void> _pickImage(
    PickImageEvent event,
    Emitter<ImageState> emit,
  ) async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      selectedImage = File(picked.path);
      emit(ImageLoaded(image: selectedImage!, caption: ""));
    }
  }


  Future<void> _generateCaption(
    GenerateCaptionEvent event,
    Emitter<ImageState> emit,
  ) async {
    if (selectedImage == null) return;

    emit((state as ImageLoaded).copyWith(isLoading: true));

    try {
      final caption = await ImageService.generateCaption(selectedImage!);
      emit((state as ImageLoaded).copyWith(caption: caption, isLoading: false));
    } catch (e) {
      emit(ImageError(e.toString()));
    }
  }


}
