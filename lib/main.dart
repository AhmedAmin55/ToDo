import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';
import 'package:to_do_app_myself/presentation_layer/screens/add_task_screen.dart';
import 'package:to_do_app_myself/presentation_layer/screens/archived_tasks_screen.dart';
import 'package:to_do_app_myself/presentation_layer/screens/done_tasks_screen.dart';
import 'package:to_do_app_myself/presentation_layer/screens/home_screen.dart';
import 'package:to_do_app_myself/presentation_layer/screens/onboarding_screen.dart';
import 'package:to_do_app_myself/presentation_layer/screens/regester_screen.dart';
import 'package:to_do_app_myself/presentation_layer/screens/task_details_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouters.onBoardingScreen,
      routes: {
        AppRouters.onBoardingScreen: (ctx) => OnboardingScreen(),
        AppRouters.regesterScreen: (ctx) => RegesterScreen(),
        AppRouters.homeScreen: (ctx) => HomeScreen(),
        AppRouters.addTaskScreen: (ctx) => AddTaskScreen(),
        AppRouters.taskDetailsScreen:(ctx)=> TaskDetailsScreen(),
        AppRouters.doneTasksScreen:(ctx)=> DoneTasksScreen(),
        AppRouters.archivedTasksScreen:(ctx)=> ArchivedTasksScreen(),
      },
    );
  }
}
