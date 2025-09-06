import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.formFieldController,
    this.enableBorder  = false,
    this.readOnly  = false,
    required this.formTitle,
    required this.formHintText,
    this.maxLines = 1,
     this.formHeight,

  });

  final TextEditingController formFieldController;
  final String formTitle, formHintText;
  final bool enableBorder,readOnly;
  final int maxLines;
  final double? formHeight;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Container(
      padding: EdgeInsets.only(top: 16, bottom: 15, left: 16, right: 16),
      height: formHeight ?? height * 0.12,
      width: width,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: enableBorder
            ? Border.all(color: AppColors.mainAppColor, width: 1.5)
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(formTitle,style: AppTextsStyle.regular22(context).copyWith(color: AppColors.black),),
          SizedBox(
            height:maxLines ==1 ?35: height*0.10,
            child: TextFormField(
              onTapOutside: (e){
                FocusManager.instance.primaryFocus!.unfocus();
              },
              readOnly:readOnly ,
              maxLines: maxLines,
              controller: formFieldController,
              keyboardType: TextInputType.text,
              cursorColor: AppColors.mainAppColor,
              decoration: InputDecoration(
                hintText: formHintText,
                hintStyle: AppTextsStyle.regular22(context),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
