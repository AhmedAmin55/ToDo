import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';
import 'package:to_do_app_myself/constant/app_images.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';
import 'package:to_do_app_myself/date_layer/models/task_model.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_appbar_for_task.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_button.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_listTile_for_date_or_time.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_text_form_field.dart';

class AddTaskScreen extends StatefulWidget {
  AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController nameTaskController = TextEditingController();
  final TextEditingController descriptionTaskController =
      TextEditingController();
  final DateTime nowDate = DateTime.now();
  DateTime? startDate;
  DateTime? endDate;
  TimeOfDay? time;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppbarForTask(title: AppTexts.addTask),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 50),
          child: Column(
            children: [
              CustomTextFormField(
                formFieldController: nameTaskController,
                formTitle: AppTexts.taskName,
                formHintText: AppTexts.enterTaskName,
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                formFieldController: descriptionTaskController,
                formTitle: AppTexts.description,
                formHintText: AppTexts.enterTheTaskDesciption,
                maxLines: 5,
                formHeight: height * 0.20,
              ),
              SizedBox(height: 16),
              CustomListtileForDateOrTime(
                leadingImage: AppImages.dateImage,
                title: AppTexts.startDate,
                subtitle: startDate == null
                    ? AppTexts.enterTheStartDate
                    : DateFormat("d MMMM, y").format(startDate!),
                trailingImage: AppImages.arrowForDateImage,
                onTap: () async {
                  startDate = await showDatePicker(
                    context: context,
                    firstDate: nowDate,
                    lastDate: DateTime(
                      nowDate.year + 1,
                      nowDate.month,
                      nowDate.day,
                    ),
                  );
                  setState(() {});
                },
              ),
              SizedBox(height: 16),
              CustomListtileForDateOrTime(
                leadingImage: AppImages.dateImage,
                title: AppTexts.endDate,
                subtitle: endDate == null
                    ? AppTexts.enterTheEndDate
                    : DateFormat("d MMMM, y").format(endDate!),
                trailingImage: AppImages.arrowForDateImage,
                onTap: () async {
                  endDate = await showDatePicker(
                    context: context,
                    firstDate: nowDate,
                    lastDate: DateTime(
                      nowDate.year + 5,
                      nowDate.month,
                      nowDate.day,
                    ),
                  );
                  setState(() {});
                },
              ),
              SizedBox(height: 16),
              CustomListtileForDateOrTime(
                leadingImage: AppImages.watchImage,
                title: AppTexts.addTime,
                subtitle: time == null
                    ? AppTexts.setATimeForTheTask
                    : time!.format(context),
                trailingImage: AppImages.arrowForDateImage,
                onTap: () async {
                  time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  setState(() {});
                },
              ),
              SizedBox(height: 50),
              CustomButton(
                color: AppColors.mainAppColor,
                text: AppTexts.addTask,
                onTap: () {
                  setState(() {
                    if (nameTaskController.text.isNotEmpty &&
                        descriptionTaskController.text.isNotEmpty &&
                        startDate != null &&
                        endDate != null &&
                        time != null) {
                      Navigator.pop(context);
                      tasks.add(
                        TaskModel(
                          taskName: nameTaskController.text,
                          time: time!.format(context),
                          taskDescription: descriptionTaskController.text,
                          startDate: DateFormat("d MMMM, y").format(startDate!),
                          endDate: DateFormat("d MMMM, y").format(endDate!),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: Duration(milliseconds: 800),
                          backgroundColor: AppColors.mainAppColor,
                          content: Text(
                            AppTexts.fillAllData,
                            style: AppTextsStyle.regular20(context),
                          ),
                        ),
                      );
                    }
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
