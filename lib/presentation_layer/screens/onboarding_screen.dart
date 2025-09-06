import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';
import 'package:to_do_app_myself/constant/app_images.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(AppImages.onBoardingImage, height: height * 0.4),
            SizedBox(height: 65),
            Text(
              AppTexts.toDoList,
              textAlign: TextAlign.center,
              style: AppTextsStyle.semiBold28(context),
            ),

            Text(
              AppTexts.dailyTask,
              textAlign: TextAlign.center,
              style: AppTextsStyle.semiBold30(context),
            ),
            SizedBox(height: 20),
            Text(
              AppTexts.appDescription,
              textAlign: TextAlign.center,
              style: AppTextsStyle.regular22(context),
            ),
            SizedBox(height: 65),
            CustomButton(
              color: AppColors.mainAppColor,
              text: AppTexts.onBoardingStart,
              image: AppImages.arrowImage,
              onTap: ()=> Navigator.pushNamed(context, AppRouters.regesterScreen),
            ),
          ],
        ),
      ),
    );
  }
}
