import 'dart:io';

import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import 'image_picker_container.dart';

class CustomDrawerHeader extends StatelessWidget {
  const CustomDrawerHeader({super.key, required this.userName,});

 final String  userName ;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return    Container(
      color: AppColors.mainAppColor,
      height: height * 0.20,
      width: double.infinity,
      child: Center(
        child: ListTile(
          leading: Container(
            height: height * 0.06,
            width: width * 0.14,
            decoration: BoxDecoration(
              color: AppColors.black,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 2),
              image: DecorationImage(
                image: FileImage(File(pickedImage!.path)),
              ),
            ),
          ),
          title: Text(userName),
        ),
      ),
    );
  }
}
