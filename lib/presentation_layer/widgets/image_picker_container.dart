import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';
import 'package:to_do_app_myself/constant/app_images.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_show_bottom_sheet.dart';

class ImagePickerContainer extends StatefulWidget {
  const ImagePickerContainer({super.key});

  @override
  State<ImagePickerContainer> createState() => _ImagePickerContainerState();
}

XFile? pickedImage;

class _ImagePickerContainerState extends State<ImagePickerContainer> {
  static final ImagePicker imagePicker = ImagePicker();

  getImage({required ImageSource source}) async {
    pickedImage = await imagePicker.pickImage(source: source);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        showBottomSheet(
          context: context,
          builder: (ctx) {
            return CustomShowBottomSheet(
              onTapForGallery: () {
                getImage(source: ImageSource.gallery);
                Navigator.pop(context);
              },
              onTapForCamera: () {
                getImage(source: ImageSource.camera);
                Navigator.pop(context);
              },
            );
          },
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: height * 0.14,
            width: width * 0.30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.mainAppColor, width: 1.5),
            ),
            child: Center(
              child: pickedImage == null
                  ? Image.asset(AppImages.imagePickerImage, width: 50)
                  : Image.file(File(pickedImage!.path), fit: BoxFit.fitWidth),
            ),
          ),
          SizedBox(height: 10,),
          Text(pickedImage == null ? AppTexts.addPhoto: AppTexts.updatePhoto,style: AppTextsStyle.regular15(context),),
        ],
      ),
    );
  }
}
