import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';



/// AvatarImagePicker displays a circular avatar image that can be uploaded
/// from the device.
///
/// Tapping the avatar opens an image picker to select a new image.
/// Provides option to compress images before uploading.
class AvatarImage extends StatelessWidget {
  const AvatarImage({
    this.compress = true,
    this.radius = 64,
    this.addButtonRadius = 18,
    this.placeholderSize = 54,
    this.withPlaceholder = true,
    this.onUpload,
    super.key,
    this.imageBytes,
    required void Function(BuildContext context) onTap,
  })
      : onTap = onTap;

  final Uint8List? imageBytes;
  final void Function(Uint8List, File)? onUpload;
  final bool compress;
  final double radius;
  final double addButtonRadius;
  final double placeholderSize;
  final bool withPlaceholder;
  final void Function(BuildContext context) onTap;

  /// Picks an image from the device's gallery or camera and passes the image
  /// bytes and file to the provided callback.
  ///
  /// Handles compressing the image before returning it.
  // Future<void> _pickImage(BuildContext context) async {
  //   final assertfile = await PickImage().pickSingleImageFromPhotoAndCamera(context);
  //   if ( assertfile  == null) return;

  //   final selectedFile = await assertfile.file;
  //   if (selectedFile == null) return;
  //   final compressed =
  //       await ImageCompress.compressFile(selectedFile);
  //   final compressedFile = compressed == null ? null : File(compressed.path);
  //   final newFile = compressedFile ?? selectedFile;
  //   final compressedBytes = compressedFile == null
  //       ? null
  //       : await PickImage().imageBytes(file: compressedFile);
  //   final bytes = compressedBytes ?? selectedFile.readAsBytesSync();
  //   onUpload?.call(bytes, newFile);
  // }

  @override
  Widget build(BuildContext context) {
    return Tappable.faded(
      onTap: () => onTap(context),
      child: Stack(
        children: [
          CircleAvatar(
            radius: radius,
            backgroundColor: Colors.grey.shade500,
            backgroundImage:
                imageBytes == null ? null : MemoryImage(imageBytes!),
            child: imageBytes != null
                ? null
                : withPlaceholder
                    ? Icon(
                        Icons.person,
                        size: placeholderSize,
                      )
                    : null,
          ),
          Positioned(
            bottom: 4,
            right: 4,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
                border: Border.all(
                  width: 2,
                  color: context.reversedAdaptiveColor,
                ),
              ),
              child: const Icon(
                Icons.add,
                size: AppSize.iconSizeSmall,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
