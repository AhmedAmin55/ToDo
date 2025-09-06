import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';
import 'package:to_do_app_myself/date_layer/models/task_model.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/done_task_widget.dart';

import '../../constant/app_texts.dart';
import '../widgets/custom_appbar_for_task.dart' show CustomAppbarForTask;
import '../widgets/is_done_widget.dart';

class DoneTasksScreen extends StatelessWidget {
  const DoneTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<TaskModel> doneTasks = tasks
        .where((element) => element.isDone == true)
        .toList();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: CustomAppbarForTask(title: AppTexts.doneTasks),
      ),
      body: doneTasks.isEmpty
          ? Center(child: Text("no"))
          : DoneTaskWidget(doneTasks: doneTasks)
    );
  }
}
