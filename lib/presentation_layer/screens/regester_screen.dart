import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_images.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_button.dart';

import '../../constant/app_colors.dart';
import '../widgets/custom_text_form_field.dart';
import '../widgets/image_picker_container.dart';

class RegesterScreen extends StatelessWidget {
  RegesterScreen({super.key});

  final TextEditingController formFieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 40),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(AppImages.regesterImage, width: width * 0.75),
              ImagePickerContainer(),
              SizedBox(height: 40),
              CustomTextFormField(
                formFieldController: formFieldController,
                formTitle: AppTexts.yourName,
                formHintText: AppTexts.enterYourName,
                enableBorder: true,
              ),
              SizedBox(height: 60),
              CustomButton(
                color: AppColors.mainAppColor,
                text: AppTexts.getStarted,
                onTap: () {
                  pickedImage == null
                      ? ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.mainAppColor,
          
                            content: Text(
                              AppTexts.fillYourImage,
                              style: AppTextsStyle.regular20(context),
                            ),
                            duration: Duration(milliseconds: 800),
                          ),
                        )
                      : Navigator.pushNamed(
                          context,
                          AppRouters.homeScreen,
                          arguments: formFieldController.text,
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
