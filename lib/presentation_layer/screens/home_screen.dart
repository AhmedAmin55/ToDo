import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app_myself/constant/app_colors.dart';
import 'package:to_do_app_myself/constant/app_images.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';
import 'package:to_do_app_myself/date_layer/models/task_model.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_appbar.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/drawer_component.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/is_done_widget.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/task_widget.dart';

import '../../constant/app_texts.dart';
import '../widgets/image_picker_container.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key, });
 //final TextEditingController formFieldController;
  final GlobalKey<ScaffoldState> drawerKey =GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    String userName = ModalRoute.of(context)!.settings.arguments.toString();
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      key: drawerKey,
      backgroundColor: AppColors.background,
      drawer: Drawer(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(topRight: Radius.circular(80)),
        ),
        child: DrawerComponent(userName: userName,),
      ),
      body: Column(children: [CustomAppbar(drawerKey: drawerKey,userName: userName,), TaskWidget()]),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        backgroundColor: AppColors.mainAppColor,
        foregroundColor: AppColors.white,
        onPressed: () =>Navigator.pushNamed(context, AppRouters.addTaskScreen),
        child: Icon(Icons.add, size: 35),
      ),
    );
  }
}
