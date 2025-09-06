import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';

import '../../constant/app_colors.dart';
import '../../date_layer/models/task_model.dart';

class IsDoneWidget extends StatefulWidget {
  const IsDoneWidget({super.key, required this.index});
final int index;
  @override
  State<IsDoneWidget> createState() => _IsDoneWidgetState();
}

class _IsDoneWidgetState extends State<IsDoneWidget> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        setState(() {
          tasks[widget.index].isDone = !tasks[widget.index].isDone;
        });
      },
      child: Container(
        width: width*0.17,
        height:height*0.034,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: BoxBorder.all(
            width: 1.5,
            color: AppColors.mainAppColor,
          ),
          color: tasks[widget.index].isDone
              ? AppColors.mainAppColor
              : AppColors.white,
        ),
        child: Center(child: Text(AppTexts.done)),
      ),
    );
  }
}
