
import '../../constant/app_images.dart';

class TaskModel {
  final String taskImage, taskName, time, taskDescription, startDate, endDate;
  bool isDone, isArchive;

  TaskModel({
    this.taskImage = AppImages.taskImage,
    required this.taskName,
    required this.time,
    required this.taskDescription,
    required this.startDate,
    required this.endDate,
    this.isArchive = false,
    this.isDone = false,
  });
}

List<TaskModel> tasks = [];
