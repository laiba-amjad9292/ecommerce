import 'dart:io';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/constants/app_enums.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/helpers/easyloading.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';

class PreviewCropper extends StatefulWidget {
  final Uint8List? bytes;
  final File? file;

  final double height;

  final CropperScreenType type;

  PreviewCropper(
      {super.key,
      required this.height,
      this.file,
      this.bytes,
      this.type = CropperScreenType.previewOnly});

  @override
  State<PreviewCropper> createState() => _PreviewCropperState();
}

class _PreviewCropperState extends State<PreviewCropper> {
  final _controller = CropController();

  bool loaded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton:
          ((widget.type == CropperScreenType.crop && loaded == true) ||
                  widget.type != CropperScreenType.crop)
              ? btns()
              : const SizedBox.shrink(),
      body: Container(
          alignment: Alignment.center,
          height: double.infinity,
          width: double.infinity,
          child: Stack(
            children: [
              widget.type != CropperScreenType.crop && widget.file != null
                  ? Image.file(widget.file ?? File(widget.file?.path ?? ""))
                  : SafeArea(
                      child: Container(
                        margin: widget.type == CropperScreenType.crop
                            ? EdgeInsets.only(bottom: 100.h, top: 20)
                            : EdgeInsets.zero,
                        child: Crop(
                          image: widget.bytes!,
                          controller: _controller,
                          onCropped: (image) async {
                            final Directory tempDir =
                                await getTemporaryDirectory();
                            final String tempPath = tempDir.path;

                            final File? file2 =
                                File('$tempPath/croppedImage.png');

                            await file2?.writeAsBytes(image);
                            // EasyLoading.dismiss();
                            Get.back(result: file2);
                          },
                          initialRectBuilder: (viewportRect, imageRect) {
                            final double halfWidth = imageRect.width / 2;
                            final double halfHeight = imageRect.height / 2;

                            return Rect.fromLTWH(
                                imageRect.left +
                                    (imageRect.width - halfWidth) / 2,
                                imageRect.top +
                                    (imageRect.height - halfHeight) / 2,
                                halfWidth,
                                halfHeight);
                          },
                          baseColor: Colors.black,
                          maskColor: Colors.black45,
                          progressIndicator: Text(
                            'processing'.tr,
                            style: stylew500(color: Colors.white),
                          ),
                          radius: 16,
                          onMoved: (newRect) {
                            // do something with current crop rect.
                          },
                          onStatusChanged: (status) {
                            // do something with current CropStatus
                          },
                          willUpdateScale: (newScale) {
                            return newScale < 10;
                          },
                          cornerDotBuilder: (size, edgeAlignment) {
                            Future.delayed(const Duration(milliseconds: 300),
                                () {
                              loaded = true;
                              if (mounted) {
                                setState(() {});
                              }
                            });
                            return const DotControl(
                              color: Colors.white,
                            );
                          },
                          clipBehavior: Clip.none,
                          interactive: false,
                          fixCropRect: false,
                        ),
                      ),
                    ),
            ],
          )),
    );
  }

  Directionality btns() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Expanded(
                child: AppButton(
                    fontColor: AppColors.Color1D2939,
                    color: Colors.white,
                    title: 'retake'.tr,
                    onTap: () {
                      Get.back();
                    })),
            16.wp,
            Expanded(
                child: AppButton(
                    title: 'use_photo'.tr,
                    onTap: () {
                      if (widget.type == CropperScreenType.crop) {
                        EasyLoading.show();
                        _controller.crop();
                      } else {
                        Get.back(result: widget.file);
                      }
                    }))
          ],
        ),
      ),
    );
  }

  double angle(EdgeAlignment edgeAlignment) {
    // if (edgeAlignment == EdgeAlignment.bottomRight) return 1;
    if (edgeAlignment == EdgeAlignment.topRight) return -1.55;
    if (edgeAlignment == EdgeAlignment.bottomLeft) return 1.55;
    if (edgeAlignment == EdgeAlignment.topLeft) return 3.18;
    return 0;
  }

  double leftPadding(EdgeAlignment edgeAlignment) {
    if (edgeAlignment == EdgeAlignment.bottomRight) return 0;
    if (edgeAlignment == EdgeAlignment.topRight) return 0;
    if (edgeAlignment == EdgeAlignment.bottomLeft) return 16;
    if (edgeAlignment == EdgeAlignment.topLeft) return 16;
    return 0;
  }

  double topPadding(EdgeAlignment edgeAlignment) {
    if (edgeAlignment == EdgeAlignment.bottomRight) return 0;
    if (edgeAlignment == EdgeAlignment.topRight) return 16;
    if (edgeAlignment == EdgeAlignment.bottomLeft) return 0;
    if (edgeAlignment == EdgeAlignment.topLeft) return 16;
    return 0;
  }

  double bottomPadding(EdgeAlignment edgeAlignment) {
    if (edgeAlignment == EdgeAlignment.bottomRight) return 16;
    if (edgeAlignment == EdgeAlignment.topRight) return 0;
    if (edgeAlignment == EdgeAlignment.bottomLeft) return 16;
    if (edgeAlignment == EdgeAlignment.topLeft) return 0;
    return 0;
  }

  double rightPadding(EdgeAlignment edgeAlignment) {
    if (edgeAlignment == EdgeAlignment.bottomRight) return 16;
    if (edgeAlignment == EdgeAlignment.topRight) return 16;
    if (edgeAlignment == EdgeAlignment.bottomLeft) return 0;
    if (edgeAlignment == EdgeAlignment.topLeft) return 0;
    return 0;
  }
}
