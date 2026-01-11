
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'colors_used/colors_used.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const MyAppBar({required this.title});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
    elevation: 3,
    title:  Text(title),
     leading: IconButton(
          icon: SvgPicture.asset('assets/images/appLogo.svg',height: 60,width: 100,),
          onPressed: () {
            // Handle menu button press
          },
        ),
         actions: [
          IconButton(
            icon: Icon(Icons.notifications_active,color: themeColor,),
            onPressed: () {
              // Navigator.of(context).push(PageRouteBuilder(
              //     opaque: false,
              //     pageBuilder: (BuildContext context, _, __) => CustomDialogBox(
              //       address: address??"",lat: lat??"",long: long??"",
              //
              //     )));
            },
          ),
        ],
  );
  }
}

showToast(String message) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: themeColor,
      textColor: Colors.white,
      fontSize: 16.0);
}