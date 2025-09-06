import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_texts.dart';

import '../../constant/app_colors.dart';
import '../../date_layer/models/task_model.dart';

class IsArchivedWidget extends StatefulWidget {
  const IsArchivedWidget({super.key, required this.index});

  final int index;

  @override
  State<IsArchivedWidget> createState() => _IsArchivedWidgetState();
}

class _IsArchivedWidgetState extends State<IsArchivedWidget> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        setState(() {
          tasks[widget.index].isArchive = !tasks[widget.index].isArchive;
        });
      },
      child: Container(
        width: width * 0.20,
        height: height * 0.034,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: BoxBorder.all(width: 1.5, color: AppColors.mainAppColor),
          color: AppColors.mainAppColor,
        ),
        child: Center(child: Text(AppTexts.unarchive)),
      ),
    );
  }
}
