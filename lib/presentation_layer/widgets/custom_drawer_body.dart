import 'package:flutter/material.dart';
import 'package:to_do_app_myself/constant/app_routers.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/drawer_body_item.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_texts.dart';

class CustomDrawerBody extends StatelessWidget {
  CustomDrawerBody({super.key});



  @override
  Widget build(BuildContext context) {
    final List drawerBodyComponent = [
      DrawerBodyItem(image: AppImages.archivedImage, title: AppTexts.archivedTasks,onTap: ()=>Navigator.pushNamed(context, AppRouters.archivedTasksScreen),),
      DrawerBodyItem(image: AppImages.doneImage, title: AppTexts.doneTasks,onTap: ()=>Navigator.pushNamed(context, AppRouters.doneTasksScreen),),
    ];
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Expanded(
      child: Container(
        child: ListView.builder(
          itemCount: drawerBodyComponent.length,
          itemBuilder: (ctx, index) => drawerBodyComponent[index],
        ),
      ),
    );
  }
}
