import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';
import 'package:to_do_app_myself/date_layer/models/task_model.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/alert_dialog_for_deleting.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_appbar_for_task.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_button.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_button_for_dialog.dart';

import '../../constant/app_images.dart';
import '../widgets/custom_listTile_for_date_or_time.dart';
import '../widgets/custom_text_form_field.dart';

class TaskDetailsScreen extends StatefulWidget {
  TaskDetailsScreen({super.key});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  final TextEditingController nameTaskController = TextEditingController();

  final TextEditingController descriptionTaskController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    TaskModel taskDetails =
        ModalRoute.of(context)!.settings.arguments as TaskModel;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppbarForTask(title: AppTexts.taskDetails),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomTextFormField(
                readOnly: true,
                formFieldController: nameTaskController,
                formTitle: AppTexts.taskName,
                formHintText: taskDetails.taskName,
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                readOnly: true,
                formFieldController: descriptionTaskController,
                formTitle: AppTexts.description,
                formHintText: taskDetails.taskDescription,
                maxLines: 5,
                formHeight: height * 0.20,
              ),
              SizedBox(height: 16),
              CustomListtileForDateOrTime(
                leadingImage: AppImages.dateImage,
                title: AppTexts.startDate,
                subtitle: taskDetails.startDate,
              ),
              SizedBox(height: 16),
              CustomListtileForDateOrTime(
                leadingImage: AppImages.dateImage,
                title: AppTexts.endDate,
                subtitle: taskDetails.endDate,
              ),
              SizedBox(height: 16),
              CustomListtileForDateOrTime(
                leadingImage: AppImages.watchImage,
                title: AppTexts.addTime,
                subtitle: taskDetails.time,
              ),
              SizedBox(height: 16),
              CustomButton(
                onTap: (){
                  taskDetails.isArchive =!taskDetails.isArchive;
                  setState(() {
        
                  });
                },
                isEndIcon: false,
                image: AppImages.archiveImageForButton,
                color:  AppColors.mainAppColor,
                text: taskDetails.isArchive? AppTexts.unarchive: AppTexts.archive,
              ),
              SizedBox(height: 16),
              CustomButton(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (ctx) {
                      return AlertDialogForDeleting(taskDetails: taskDetails,);
                    },
                  );
                },
                isEndIcon: false,
                image: AppImages.deleteImage,
                color: AppColors.red,
                text: AppTexts.delete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
