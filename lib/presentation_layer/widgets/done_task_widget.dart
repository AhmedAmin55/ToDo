import 'package:flutter/material.dart';
import 'package:to_do_app_myself/date_layer/models/task_model.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';

class DoneTaskWidget extends StatelessWidget {
  const DoneTaskWidget({super.key, required this.doneTasks});
final List<TaskModel> doneTasks;
  @override
  Widget build(BuildContext context) {
    return  Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: ListView.builder(
          itemCount: doneTasks.length,
          itemBuilder: (ctx, index) => GestureDetector(
            onTap: () {},
            child: Card(
              color: AppColors.white,
              elevation: 0,
              child: ListTile(
                minTileHeight: 80,
                leading: Image.asset(
                  doneTasks[index].taskImage,
                  width: 40,
                ),
                title: Text(
                  doneTasks[index].taskName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextsStyle.semiBold25(
                    context,
                  ).copyWith(color: AppColors.black),
                ),
                subtitle: Text(
                  doneTasks[index].time,
                  style: AppTextsStyle.regular15(
                    context,
                  ).copyWith(color: AppColors.blue),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      doneTasks[index].startDate,
                      style: AppTextsStyle.regular15(
                        context,
                      ).copyWith(color: AppColors.grey),
                    ),
                    SizedBox(height: 10,),
                    Text(
                      doneTasks[index].endDate,
                      style: AppTextsStyle.regular15(
                        context,
                      ).copyWith(color: AppColors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
