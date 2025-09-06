import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_texts.dart';

class DrawerBodyItem extends StatelessWidget {
  const DrawerBodyItem({super.key, required this.image, required this.title, this.onTap});
  final String image ,title ;
  final GestureTapCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(right: 24,bottom: 20),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: height * 0.06,
          width: width,
          decoration: BoxDecoration(
            color: AppColors.mainAppColor.withOpacity(0.10),
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(15),
              bottomRight: Radius.circular(15),
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 22),
              Image.asset(image, width: 30),
              SizedBox(width: 15),
              Text(title,style: AppTextsStyle.medium20(context),),
            ],
          ),
        ),
      ),
    );
  }
}
