import 'dart:io' show File;
import 'dart:typed_data' show Uint8List;

import 'package:flutter_image_compress/flutter_image_compress.dart' as flutter_image_compress;
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

/// Image pipeline:
/// 1) (UI) crop via `image_cropper`
/// 2) compress/resize via `flutter_image_compress`
/// 3) return `Uint8List` ready for upload
final class ImageHelper {
  const ImageHelper();

  Future<Uint8List> pipelineFromXFile({
    required XFile xfile,
    int resizeMaxDimension = 1080,
    int quality = 80,
    CropAspectRatio aspectRatio = const CropAspectRatio(ratioX: 1, ratioY: 1),
  }) async {
    final sourcePath = xfile.path;

    // Crop is interactive UI: if user cancels, keep original.
    final cropped = await ImageCropper().cropImage(
      sourcePath: sourcePath,
      aspectRatio: aspectRatio,
      compressFormat: ImageCompressFormat.jpg,
      compressQuality: quality,
      uiSettings: <PlatformUiSettings>[
        AndroidUiSettings(
          toolbarTitle: 'Crop ảnh',
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: true,
        ),
        IOSUiSettings(title: 'Crop ảnh', aspectRatioLockEnabled: true),
      ],
    );

    final uploadSourcePath = cropped?.path ?? sourcePath;

    // Compress/resize to bytes for uploading.
    final bytes = await flutter_image_compress.FlutterImageCompress.compressWithFile(
      uploadSourcePath,
      minWidth: resizeMaxDimension,
      minHeight: resizeMaxDimension,
      quality: quality,
      format: flutter_image_compress.CompressFormat.jpeg,
    );

    if (bytes != null) {
      return bytes;
    }

    return File(uploadSourcePath).readAsBytes();
  }
}
