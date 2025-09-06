import 'package:flutter/material.dart' ;
import 'package:to_do_app_myself/date_layer/models/task_model.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/is_archived_widget.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/is_done_widget.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';

class ArchivedTasksWidget extends StatelessWidget {
  const ArchivedTasksWidget({super.key, required this.archivedTasks});
  final List<TaskModel> archivedTasks;
  @override
  Widget build(BuildContext context) {
    return  Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: ListView.builder(
          itemCount: archivedTasks.length,
          itemBuilder: (ctx, index) => GestureDetector(
            onTap: () {},
            child: Card(
              color: AppColors.white,
              elevation: 0,
              child: ListTile(
                minTileHeight: 80,
                leading: Image.asset(
                  archivedTasks[index].taskImage,
                  width: 40,
                ),
                title: Text(
                  archivedTasks[index].taskName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextsStyle.semiBold25(
                    context,
                  ).copyWith(color: AppColors.black),
                ),
                subtitle: Text(
                  archivedTasks[index].time,
                  style: AppTextsStyle.regular15(
                    context,
                  ).copyWith(color: AppColors.blue),
                ),
                trailing: IsArchivedWidget(index: index),
              ),
            ),
          ),
        ),
      ),
    );;
  }
}
