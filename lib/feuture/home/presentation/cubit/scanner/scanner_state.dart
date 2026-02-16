import 'dart:io';

abstract class ScannerState {
  const ScannerState();

  List<Object?> get props => [];
}

class ScannerInitial extends ScannerState {}

class ScannerReady extends ScannerState {}

class ScannerError extends ScannerState {
  final String message;
  const ScannerError(this.message);

  @override
  List<Object?> get props => [message];
}

class ImageCaptured extends ScannerState {
  final File imageFile;
  const ImageCaptured(this.imageFile);

  @override
  List<Object?> get props => [imageFile];
}

class ImageAnalyzing extends ScannerState {}

class ImageAnalysisSuccess extends ScannerState {
  final String appName;
  final String description;
  final File imageFile;
  final String link;
  const ImageAnalysisSuccess({
    required this.appName,
    required this.description,
    required this.imageFile,
    required this.link,
  });

  @override
  List<Object?> get props => [appName, description, imageFile, link];
}

class ImageAnalysisFailed extends ScannerState {
  final String message;
  const ImageAnalysisFailed(this.message);

  @override
  List<Object?> get props => [message];
}
