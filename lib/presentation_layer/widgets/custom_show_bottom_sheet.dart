import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';
import 'package:to_do_app_myself/constant/app_images.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';

class CustomShowBottomSheet extends StatefulWidget {
  const CustomShowBottomSheet({
    super.key,
    required this.onTapForCamera,
    required this.onTapForGallery,
  });

  final GestureTapCallback onTapForCamera;
  final GestureTapCallback onTapForGallery;

  @override
  State<CustomShowBottomSheet> createState() => _CustomShowBottomSheetState();
}

class _CustomShowBottomSheetState extends State<CustomShowBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: widget.onTapForGallery,
            child: Container(
              height: height * 0.10,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30)),
                color: AppColors.mainAppColor,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.photo_camera_back_outlined, size: 30),
                  Text(
                    AppTexts.gallery,
                    style: AppTextsStyle.regular22(
                      context,
                    ).copyWith(color: AppColors.black),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: widget.onTapForCamera,
            child: Container(
              height: height * 0.10,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topRight: Radius.circular(30)),
                color: AppColors.mainAppColor,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo_outlined, size: 30),
                  Text(
                    AppTexts.camera,
                    style: AppTextsStyle.regular22(
                      context,
                    ).copyWith(color: AppColors.black),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
