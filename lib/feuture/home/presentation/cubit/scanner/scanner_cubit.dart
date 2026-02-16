import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_state.dart';
import 'package:scaner/core/network/service/scanner_service.dart';
import 'package:camera/camera.dart';

import 'package:scaner/core/network/database/scan_database.dart';
import 'package:scaner/core/models/scan_result.dart';

class ScannerCubit extends Cubit<ScannerState> {
  CameraController? _controller;
  final ScannerService _aiService = ScannerService();
  final ScanDatabase _database = ScanDatabase();

  ScannerCubit() : super(ScannerInitial());

  void resetScanner() {
    if (_controller != null && _controller!.value.isInitialized) {
      emit(ScannerReady());
    }
  }

  CameraController? get controller => _controller;

  Future<void> initCamera() async {
    try {
      final cameras = await availableCameras();
      _controller = CameraController(
        cameras.first,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await _controller!.initialize();
      debugPrint("✅ camera initialized");
      emit(ScannerReady());
    } catch (e) {
      debugPrint("❌ camera initialization failed: ${e.toString()}");
      emit(ScannerError(e.toString()));
    }
  }

  Future<void> captureImage() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      emit(const ScannerError("Camera not ready"));
      return;
    }

    try {
      await pauseCamera();
      final picture = await _controller!.takePicture();
      final file = File(picture.path);
      debugPrint("✅   image captured: ${file.path}");
      emit(ImageCaptured(file));
    } catch (e) {
      debugPrint("❌   image captured failed: ${e.toString()}");
      emit(ScannerError(e.toString()));
    }
  }

  Future<void> analyzeImage(File imageFile) async {
    emit(ImageAnalyzing());
    try {
      var result = await _aiService.analyzeImage(imageFile);

      if (result.description.contains('.com') ||
          result.description.contains('www.')) {
        result = ImageAnalysisResult(
          appName: result.appName,
          description: result.description,
          type: ScanType.website,
          link: result.link,
        );
      }
      final scan = Scan(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        details: result,
        timestamp: DateTime.now(),
        imagePath: imageFile.path,
        type: result.type,
      );
      await _database.saveScan(scan);

      emit(
        ImageAnalysisSuccess(
          appName: result.appName,
          description: result.description,
          imageFile: imageFile,
          link: result.link,
        ),
      );
    } catch (e) {
      emit(ImageAnalysisFailed(e.toString()));
    } finally {
      await resumeCamera();
    }
  }

  Future<void> pauseCamera() async {
    if (_controller != null && _controller!.value.isInitialized) {
      await _controller!.pausePreview();
      debugPrint("⏸️ Camera preview paused");
    }
  }

  Future<void> resumeCamera() async {
    if (_controller != null && _controller!.value.isInitialized) {
      await _controller!.resumePreview();
      debugPrint("▶️ Camera preview resumed");
    }
  }

  @override
  Future<void> close() {
    _controller?.dispose();
    return super.close();
  }
}
