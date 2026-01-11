

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'colors_used/colors_used.dart';
import 'constants.dart';

class MyBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final void Function(int) onTap;
  final List<BottomMenus> menus;
   MyBottomNavigationBar({required this.currentIndex, required this.onTap,required List<BottomMenus> this.menus});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
         type: BottomNavigationBarType.fixed, ///This allow more than 3 items
     backgroundColor: Colors.white,
     selectedItemColor: themeColor,
    currentIndex: currentIndex,
     onTap: onTap,
    items: buildNavigationItems(menus),
  );
  }
}

  List<BottomNavigationBarItem> buildNavigationItems(List<BottomMenus> menus) {
    return [
      for (var menu in menus)
        BottomNavigationBarItem(
          icon: SvgPicture.network(
            menu.icoPath,
            width: 32,
            height: 32,
          ),
          label: menu.menuTitle,
        ),
    ];
  }