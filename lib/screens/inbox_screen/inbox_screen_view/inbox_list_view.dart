import 'dart:io';

import 'package:product_management/screens/home_screen/home_bloc/bloc.dart';
import 'package:product_management/screens/home_screen/home_view/view.dart';
import 'package:product_management/screens/inbox_screen/inbox_screen_view/task_detail_screen.dart';
import 'package:product_management/screens/inbox_screen/inbox_screen_view/task_list_screen.dart';
import 'package:product_management/screens/inbox_screen/model/inbox_model.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:product_management/utils/common_widgets/app_bar.dart';

import '../../../network/web_urls.dart';
import '../../../utils/common_widgets/colors_used/colors_used.dart';

import '../../../utils/common_widgets/constants.dart';
import '../inbox_bloc/inbox_bloc.dart';
import '../inbox_bloc/inbox_state.dart';
import 'package:flutter/material.dart';

class ProjectDetailScreen extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        title: Text("Project Details",),
        backgroundColor: themeColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  buildOptionTile(
                    context,
                    title: "Meeting",
                    icon: Icons.video_call,
                    color: Colors.blue,
                    onTap: () {
                      // Navigate to Meeting screen
                    },
                  ),
                  buildOptionTile(
                    context,
                    title: "Story",
                    icon: Icons.book,
                    color: Colors.orange,
                    onTap: () {
                      // Navigate to Story screen
                    },
                  ),
                  buildOptionTile(
                    context,
                    title: "Task",
                    icon: Icons.check_circle,
                    color: Colors.green,
                    onTap: () {
                       Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => TaskTicketListScreen()),
  );
                      // Navigate to Task screen
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    
    );
  }
}

class OptionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  OptionCard({required this.title, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        color: color.withOpacity(0.1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: color,
            ),
            SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

  Widget buildOptionTile(
      BuildContext context, {
      required String title,
      required IconData icon,
      required Color color,
      required VoidCallback onTap,
    }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color, width: 1.5),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: color,
            ),
            SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }


