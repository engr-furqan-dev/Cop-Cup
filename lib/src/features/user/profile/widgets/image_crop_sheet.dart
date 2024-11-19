import 'package:flutter/material.dart';

import '../../calender/pages/image_cropper_content_page.dart';

class ImageCropperBottomSheet {
  final BuildContext context;

  ImageCropperBottomSheet(this.context);

  void showBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: ImageCropperContent(),
        );
      },
    );
  }
}
