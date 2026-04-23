import 'dart:io';

abstract class ImageState {}

class ImageInitial extends ImageState {}

class ImageLoading extends ImageState {}

class ImageLoaded extends ImageState {
  final File image;
  final String caption;
  final bool isLoading;

  ImageLoaded({
    required this.image,
    required this.caption,
    this.isLoading = false,
  });

  ImageLoaded copyWith({
    File? image,
    String? caption,
    bool? isLoading,
  }) {
    return ImageLoaded(
      image: image ?? this.image,
      caption: caption ?? this.caption,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ImageError extends ImageState {
  final String message;

  ImageError(this.message);
}
