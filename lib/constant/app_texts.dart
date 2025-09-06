import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';

class AppTexts {
  static const String toDoList = "ToDo List";
  static const String dailyTask = "Daily Task";
  static const String appDescription =
      "This productive tool is designed to help\nyou better manage your task\nproject-wise conveniently!";
  static const String onBoardingStart = "Let’s Start";
  static const String addPhoto = "Add Photo";
  static const String yourName = "Your Name";
  static const String enterYourName = "Enter Your Name  ";
  static const String getStarted = "Get Started";
  static const String camera = "Camera";
  static const String gallery = "Gallery";
  static const String updatePhoto = "Update photo";
  static const String hello = "Hello!";
  static const String addTask = "Add Task";
  static const String taskName = "Task Name";
  static const String enterTaskName = "Enter The Task Name  ";
  static const String description = "Description";
  static const String enterTheTaskDesciption = "Enter The Task Desciption  ";
  static const String startDate = "Start Date";
  static const String enterTheStartDate = "Enter The Start Date";
  static const String endDate = "End Date";
  static const String enterTheEndDate = "Enter The End Date";
  static const String addTime = "Add Time";
  static const String setATimeForTheTask = "Set a Time For The Task";
  static const String doneTasks = "Done Tasks";
  static const String done = "Done";
  static const String archivedTasks = "Archived Tasks";
  static const String archive = "Archive";
  static const String unarchive = "Unarchive";
  static const String delete = "Delete";
  static const String fillYourImage = "Fill your image";
  static const String fillAllData = "Fill all date";
  static const String taskDetails = "Task Details";
  static const String areYouSure = "Are you sure you want to delete this task?  ";
  static const String yes = "Yes";
  static const String cancel = "Cancel";
}

class AppTextsStyle {
  static TextStyle semiBold28(BuildContext context) {
    return TextStyle(
      color: AppColors.black,
      fontFamily: "LexendDeca_SemiBold",
      fontSize: getResponsiveTextsize(context, baseFontsize: 28),
      fontWeight: FontWeight.w800,
    );
  } static TextStyle semiBold16(BuildContext context) {
    return TextStyle(
      color: AppColors.white,
      fontFamily: "LexendDeca_SemiBold",
      fontSize: getResponsiveTextsize(context, baseFontsize: 18),
      fontWeight: FontWeight.w800,
    );
  }

  static TextStyle semiBold30(BuildContext context) {
    return TextStyle(
      color: AppColors.black,
      fontFamily: "LexendDeca-Bold",
      fontSize: getResponsiveTextsize(context, baseFontsize: 30),
      fontWeight: FontWeight.w900,
    );
  }

  static TextStyle regular22(BuildContext context) {
    return TextStyle(
      color: AppColors.grey,
      fontFamily: "LexendDeca-Regular",
      fontSize: getResponsiveTextsize(context, baseFontsize: 22),
    );
  }static TextStyle regular20(BuildContext context) {
    return TextStyle(
      color: AppColors.black,
      fontFamily: "LexendDeca-Regular",
      fontSize: getResponsiveTextsize(context, baseFontsize: 20),
      fontWeight: FontWeight.w500
    );
  }
 static TextStyle regular15(BuildContext context) {
    return TextStyle(
      color: AppColors.black,
      fontFamily: "LexendDeca-Regular",
      fontSize: getResponsiveTextsize(context, baseFontsize: 15),
    );
  }

  static TextStyle semiBold25(BuildContext context) {
    return TextStyle(
      color: AppColors.white,
      fontFamily: "LexendDeca-Regular",
      fontSize: getResponsiveTextsize(context, baseFontsize: 25),
      fontWeight: FontWeight.w700,
    );
  }static TextStyle semiBold23(BuildContext context) {
    return TextStyle(
      color: AppColors.white,
      fontFamily: "LexendDeca-Regular",
      fontSize: getResponsiveTextsize(context, baseFontsize: 23),
      fontWeight: FontWeight.w700,
    );
  }  static TextStyle semiBold27(BuildContext context) {
    return TextStyle(
      color: AppColors.black,
      fontFamily: "LexendDeca-Regular",
      fontSize: getResponsiveTextsize(context, baseFontsize: 27),
      fontWeight: FontWeight.w600,
    );
  } static TextStyle medium20(BuildContext context) {
    return TextStyle(
      color: AppColors.textInDrawerColor,
      fontFamily: "LexendDeca_Medium",
      fontSize: getResponsiveTextsize(context, baseFontsize: 20),
      fontWeight: FontWeight.w700,
    );
  }static TextStyle medium22(BuildContext context) {
    return TextStyle(
      height: 2,
      color: AppColors.black,
      fontFamily: "LexendDeca_Medium",
      fontSize: getResponsiveTextsize(context, baseFontsize: 22),
      fontWeight: FontWeight.w500,
    );
  }
}

double getResponsiveTextsize(
  BuildContext context, {
  required double baseFontsize,
}) {
  double scaleFactor = getScaleFactor(context);
  double responsiveFontsize = scaleFactor * baseFontsize;
  double lowerLimit = baseFontsize * 0.8;
  double upperLimit = baseFontsize * 1.2;

  return responsiveFontsize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor(BuildContext context) {
  double width = MediaQuery.sizeOf(context).width;
  if (width <= 600) {
    return width / 560;
  }
  if (width > 600 && width <= 1100) {
    return width / 1050;
  } else {
    return width / 1900;
  }
}
