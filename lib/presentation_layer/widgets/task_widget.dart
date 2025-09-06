import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';
import '../../date_layer/models/task_model.dart';
import 'is_done_widget.dart';

class TaskWidget extends StatelessWidget {
  const TaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (ctx, index) => GestureDetector(
            onTap: (){
              Navigator.pushNamed(context,AppRouters.taskDetailsScreen, arguments: tasks[index] );
            },
            child: Card(
              color: AppColors.white,
              elevation: 0,
              child: ListTile(
                minTileHeight: 80,
                leading: Image.asset(tasks[index].taskImage, width: 40),
                title: Text(
                  tasks[index].taskName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextsStyle.semiBold25(
                    context,
                  ).copyWith(color: AppColors.black),
                ),
                subtitle: Text(
                  tasks[index].time,
                  style: AppTextsStyle.regular15(
                    context,
                  ).copyWith(color: AppColors.blue),
                ),
                trailing: IsDoneWidget(index: index),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
