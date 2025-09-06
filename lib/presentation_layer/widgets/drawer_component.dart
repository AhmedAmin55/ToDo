
import 'package:flutter/material.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_drawer_body.dart';
import 'package:to_do_app_myself/presentation_layer/widgets/custom_drawer_header.dart';

class DrawerComponent extends StatelessWidget {
  const DrawerComponent({super.key, required this.userName, });
final String userName;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomDrawerHeader( userName: userName,),
    CustomDrawerBody()
      ],
    );
  }
}
