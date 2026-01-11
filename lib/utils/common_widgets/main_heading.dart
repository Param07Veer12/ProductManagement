
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';
import 'package:flutter/material.dart';

class MainHeading extends StatefulWidget {
    final title;
    final VoidCallback onAction;

  const MainHeading( {required this.onAction,required  this.title,super.key});

  @override
  State<MainHeading> createState() => _MainHeadingState();
}

class _MainHeadingState extends State<MainHeading> {
  @override
  Widget build(BuildContext context) {
    // ignore: sort_child_properties_last
    return   SizedBox(child:
         Material(color: themeColor,child: Row(
           crossAxisAlignment: CrossAxisAlignment.center,
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: 
         [ 
          IconButton(
    icon: Icon(Icons.arrow_back,),
    color: Colors.white,
    onPressed: widget.onAction,
  ),
           Text(widget.title,textAlign: TextAlign.center),
           SizedBox(width: 40,)
         ]
         ),
         textStyle: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),width: double.infinity,height: 50,);
  }
}