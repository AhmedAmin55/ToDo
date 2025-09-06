import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';

class CustomListtileForDateOrTime extends StatelessWidget {
  const CustomListtileForDateOrTime({
    super.key,
    required this.leadingImage,
    required this.title,
    required this.subtitle,
     this.trailingImage,
    this.onTap,
  });

  final String leadingImage, title, subtitle;
  final String? trailingImage;
  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      elevation: 0,
      child: ListTile(
        minTileHeight: 80,
        leading: Image.asset(leadingImage, width: 30),
        title: Text(title,style: AppTextsStyle.regular22(context).copyWith(color: AppColors.black),),
        subtitle: Text(subtitle,style: AppTextsStyle.regular22(context),),
        trailing: GestureDetector(
          onTap: onTap,
          child: trailingImage ==null? SizedBox(): Image.asset(trailingImage!),
        ),
      ),
    );
  }
}
