import 'package:flutter/material.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/image_picker_container.dart';

import '../../constant/app_texts.dart';

class CustomButtonForDialog extends StatelessWidget {
  const CustomButtonForDialog({
    super.key,
    required this.color,
    this.onTap,
    required this.text,
  });

  final GestureTapCallback? onTap;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        height: height * 0.045,
        width: width*0.25,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextsStyle.semiBold23(context),
          ),
        ),
      ),
    );
  }
}
