import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_texts.dart';

class CustomAppbarForTask extends StatelessWidget {
  const CustomAppbarForTask({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: true,
      title: Text(title,style: AppTextsStyle.semiBold27(context)),
      leading: Row(
        children: [
          SizedBox(width: 22,),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Image.asset(AppImages.leftArrowImage,width: 30,),
          ),
        ],
      ),
    );
  }
}
