import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_texts.dart';
import 'image_picker_container.dart';

class CustomAppbar extends StatelessWidget {
   CustomAppbar({super.key, required this.drawerKey, required this.userName});
  final DateTime dateTime =DateTime.now();
  final GlobalKey<ScaffoldState> drawerKey;
  final String userName;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return   Container(
      padding: EdgeInsets.only(top: 44, bottom: 24, left: 24, right: 24),
      width: width,
      height: height * 0.20,
      color: AppColors.mainAppColor,
      child: Center(
        child: Row(
          children: [
            GestureDetector(
              onTap: (){
                drawerKey.currentState!.openDrawer();
              },
              child: Image.asset(AppImages.menu, width: width * 0.09),
            ),
            SizedBox(width: 28),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  AppTexts.hello,
                  style: AppTextsStyle.regular15(context).copyWith( color:  AppColors.blue),
                ),
                Text(userName, style: AppTextsStyle.semiBold25(context).copyWith(color: AppColors.blue)),
                SizedBox(height: 10),
                Text("${DateFormat.MMMMEEEEd().format(dateTime)}th", style: AppTextsStyle.semiBold16(context)),
                SizedBox(height: 10),
              ],
            ),
            Expanded(child: SizedBox()),
            Container(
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
          ],
        ),
      ),
    );
  }
}
