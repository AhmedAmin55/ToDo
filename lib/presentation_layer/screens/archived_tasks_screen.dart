import 'package:flutter/material.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/archived_tasks_widget.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';
import '../../date_layer/models/task_model.dart';
import '../widgets/custom_appbar_for_task.dart';
import '../widgets/done_task_widget.dart';

class ArchivedTasksScreen extends StatefulWidget {
  const ArchivedTasksScreen({super.key});

  @override
  State<ArchivedTasksScreen> createState() => _ArchivedTasksScreenState();
}

class _ArchivedTasksScreenState extends State<ArchivedTasksScreen> {
  @override
  Widget build(BuildContext context) {
    List<TaskModel> archivedTasks = tasks
        .where((element) => element.isArchive == true)
        .toList();
    return Scaffold(
        backgroundColor: AppColors.background,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(100),
          child: CustomAppbarForTask(title: AppTexts.doneTasks),
        ),
        body: archivedTasks.isEmpty
            ? Center(child: Text("no"))
            : ArchivedTasksWidget(archivedTasks: archivedTasks,)
    );
  }
}
