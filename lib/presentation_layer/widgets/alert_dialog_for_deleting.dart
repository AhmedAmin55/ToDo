import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';
import 'package:to_do_app_myself/date_layer/models/task_model.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';
import 'custom_button_for_dialog.dart';

class AlertDialogForDeleting extends StatelessWidget {
  const AlertDialogForDeleting({super.key, required this.taskDetails});
final TaskModel taskDetails;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Text(
        AppTexts.areYouSure,
        style: AppTextsStyle.medium22(context),
        textAlign: TextAlign.start,

      ),
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25,),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButtonForDialog(color: AppColors.red, text: AppTexts.yes
              ,onTap: (){
                tasks.remove(taskDetails);
                Navigator.pop(context);
                Navigator.pop(context);

                },
              ),
              SizedBox(width: 30,),
              CustomButtonForDialog(color: AppColors.mainAppColor, text: AppTexts.cancel,onTap: ()=>Navigator.pop(context),),
            ],
          ),
        ),

      ],
    );
  }
}
