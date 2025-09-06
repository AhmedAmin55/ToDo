import 'package:flutter/material.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/image_picker_container.dart';

import '../../constant/app_texts.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.color,
    this.onTap,
    required this.text,
    this.image, this.style,  this.isEndIcon =true,
  });

  final GestureTapCallback? onTap;
  final String text;
  final String? image;
  final Color color;
  final TextStyle? style;
  final bool isEndIcon;
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        height: height * 0.06,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: isEndIcon ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: AppTextsStyle.semiBold25(context),
              ),
            ),
            image != null
                ? Image.asset(image!, width: width * 0.06)
                : SizedBox(),
          ],
        ) :Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextsStyle.semiBold25(context),
            ),
            SizedBox(width: 8,),
            image != null
                ? Image.asset(image!, width: width * 0.06)
                : SizedBox(),
          ],
        )
      ),
    );
  }
}
