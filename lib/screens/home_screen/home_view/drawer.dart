 
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:product_management/screens/home_screen/home_bloc/bloc.dart';
import 'package:product_management/screens/home_screen/home_bloc/state.dart';
import 'package:product_management/screens/scan_history/inbox_bloc/inbox_bloc.dart';
import 'package:product_management/screens/scan_history/inbox_screen_view/inbox_list_view.dart';
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';

import '../../../utils/common_widgets/constants.dart';
import '../../login_screen/bloc/login_screen_bloc.dart';
import '../../login_screen/view/login_screen.dart';

 
class DrawerWidget extends StatelessWidget {
List sideMenuList = ["Logout"];

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<HomeViewBloc, HomeViewState>(
        builder: (context, state) {

         return   Padding(
                    padding: EdgeInsets.only(top: 80.0),

        child: Drawer(
      backgroundColor: Colors.white,

      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          SizedBox(height: 10,),
        
              // Padding(
              //   padding: EdgeInsets.only(left: 20),
              //   child: Container(
              //     width: double.infinity,
              //     color: Colors.white,
              //     child: Align(
              //       alignment: Alignment.centerLeft,
              //       child: Image.asset('assets/images/Applogo.png',height: 50,),
              //     ),
              //   ),
              // ),
              const SizedBox(
                height: 20,
              ),
         

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: Text("Hello, " + ( state.userName ?? ""),style: TextStyle(fontSize: 19,color: themeColor),),
                          ),
                        ),
                const SizedBox(
                height: 20,
              ),
                  Container(
                height: 1,
                color: Colors.grey,
              ),

          Padding(

              padding: const EdgeInsets.only(left: 0),
              child: sideMenuListWidget(sideMenuList!,context)),

        ],
      ),
    )
         );
     });
  }


}

  Widget sideMenuListWidget(List  sideMenuModel,BuildContext context){
    final EncryptedSharedPreferences encryptedSharedPreferences =
    EncryptedSharedPreferences();
    return ListView.builder(
      padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics:const  NeverScrollableScrollPhysics(),
        itemCount: sideMenuModel.length,
        itemBuilder: (context,index){


          return  ExpansionTile(
            onExpansionChanged: (isExpanded) {
              if (isExpanded == true)
              {

                // The current tile with 'index' is expanded
                if (sideMenuModel[index] == "Logout")
                {
                  Navigator.pop(context);

                  // print(sideMenuModel[index].mainHeading);
                  context.read<HomeViewBloc>().logout(true);
                }
               
         
     if (sideMenuModel[index] == "Scan History")
                {
                  Navigator.pop(context);
           Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
                        return BlocProvider(
                          create: (context)=>ScanHistoryViewBloc(context: context),
                          child:   ScanList() ,
                        );
                      }), (route) => true) ;
                }
              }

            },
            title: Text(sideMenuModel[index]),
            // trailing : Icons.arrow_downward,
            leading : sideMenuModel[index] == "Logout" ? Icon(Icons.logout) : Icon(Icons.history),
             backgroundColor: Colors.white,
             collapsedBackgroundColor: Colors.white,
            //  collapsedIconColor: Colors.transparent,

            controlAffinity: ListTileControlAffinity.leading,
            // children:sideMenuModel[index].subMenu.map((e) {
            //   return InkWell(
            //       onTap: (){

            //         print('value of inbox option-------->${e.code}');
            //         context.read<HomeViewBloc>().moveToScreenDestination(e.destinationPath);
            //       },

            //       child: ListTile(title: Text(e.subMenu),leading: SvgPicture.network(
            //    e.icon
              
            //   ),));
            // }

            // ).toList(),



          );
        }

    );
}
