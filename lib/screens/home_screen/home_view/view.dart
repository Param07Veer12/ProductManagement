import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:product_management/screens/home_screen/home_bloc/bloc.dart';
import 'package:product_management/screens/home_screen/home_bloc/state.dart';
import 'package:product_management/screens/home_screen/home_view/add_proj_dialogue.dart';
import 'package:product_management/screens/home_screen/home_view/drawer.dart';
import 'package:product_management/screens/pop_up/view/pop_up_view.dart';
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';
import 'package:product_management/utils/common_widgets/constants.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:upgrader/upgrader.dart';
import '../../inbox_screen/inbox_bloc/inbox_bloc.dart';
import '../../inbox_screen/inbox_screen_view/inbox_list_view.dart';
import '../../login_screen/bloc/login_screen_bloc.dart';
import '../../login_screen/view/login_screen.dart';


class HomeViewPage extends StatefulWidget {
  const HomeViewPage({super.key});

  @override
  State<StatefulWidget> createState() => _HomeScreenState();

}

class _HomeScreenState extends State<HomeViewPage> {
    final int completedProjects = 4;
  final int inProgressProjects = 3;
  final int pendingProjects = 2;
  final int onHoldProjects = 1;
  final int canceledProjects = 1;
  final EncryptedSharedPreferences encryptedSharedPreferences =
  EncryptedSharedPreferences();
  final int totalProjects = 4 + 3 + 2 + 1 + 1;
 final List<Map<String, String>> allProjects = [
    {'name': 'Project A', 'status': 'Completed'},
    {'name': 'Project B', 'status': 'In Progress'},
    {'name': 'Project C', 'status': 'Pending'},
    {'name': 'Project D', 'status': 'On Hold'},
    {'name': 'Project E', 'status': 'Canceled'},
  ];
   
  @override
  initState() {
    context.read<HomeViewBloc>().getUsername();


    // TODO: implement initState
    super.initState();
  }
    File? file ;
    PlatformFile? fileData ;

  String selectedFileName='';
  bool fromhistory = false;
         final picker = ImagePicker();

  
  
  List<Map<String, dynamic>> projects = [];





  GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

    void addProject(String name, String description, String status, DateTime dueDate) {
    setState(() {
      projects.add({
        'name': name,
        'description': description,
        'status': status,
        'dueDate': dueDate,
      });
    });
  }
  void openAddProjectDialog() {
    showDialog(
      context: context,
      builder: (context) => AddProjectDialog(onAddProject: addProject),
    );
  }
  @override
  Widget build(BuildContext context) {
     final Map<String, double> dataMap = {
      "Completed": completedProjects.toDouble(),
      "In Progress": inProgressProjects.toDouble(),
      "Pending": pendingProjects.toDouble(),
      "On Hold": onHoldProjects.toDouble(),
      "Canceled": canceledProjects.toDouble(),
    };
      final List<Color> colorList = [
      Colors.green,
      Colors.blue,
      Colors.orange,
      Colors.yellow,
      Colors.red,
    ];
       final List<Map<String, dynamic>> allProjects = [
      {'name': 'Project A', 'status': 'Completed', 'icon': Icons.check_circle, 'color': Colors.green},
      {'name': 'Project B', 'status': 'In Progress', 'icon': Icons.work, 'color': Colors.blue},
      {'name': 'Project C', 'status': 'Pending', 'icon': Icons.hourglass_top, 'color': Colors.orange},
      {'name': 'Project D', 'status': 'On Hold', 'icon': Icons.pause_circle_filled, 'color': Colors.yellow},
      {'name': 'Project E', 'status': 'Canceled', 'icon': Icons.cancel, 'color': Colors.red},
    ];

    return BlocListener<HomeViewBloc, HomeViewState>(
      listener: (context, state) {
     if (state.logout == true)
     {

       logoutDialog(context);
     }
      if (state.success == true)
     {

          //  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
          //               return BlocProvider(
          //                 create: (context)=>InboxScreenViewBloc(context: context,mainMasterDataModel: state.masterDataModel),
          //                 child:   MyInboxList(pickedImage : file!,fromhistory: fromhistory,) ,
          //               );
          //             }), (route) => true) ;
     }
       if (state.isError == true)
     {

     Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpView(
                    popUpTitle: state.errorMessage??"",
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));     }
      },
      child: 
      // UpgradeAlert(
     //  child: 
        BlocBuilder<HomeViewBloc, HomeViewState>(
        builder: (context, state) {
          return  Scaffold(
            key: _scaffoldKey,
            appBar: AppBar(
              elevation: 3,
              title: const Text('Home',),
              backgroundColor: themeColor,
            ),
           
          drawer: DrawerWidget(),

            body: Center(
              child: ListView(
                children: [
                  SizedBox(height: 30,),
                    Text(
                "Total Projects: $totalProjects",
                              textAlign: TextAlign.center,

                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
                SizedBox(height: 30),
            
             PieChart(
              dataMap: dataMap,
              animationDuration: Duration(milliseconds: 800),
              chartLegendSpacing: 32,
              chartRadius: MediaQuery.of(context).size.width / 2.5,
              colorList: colorList,
              initialAngleInDegree: 0,
              chartType: ChartType.ring,
              ringStrokeWidth: 32,
              centerText: "Projects",
              legendOptions: LegendOptions(
                showLegendsInRow: false,
                legendPosition: LegendPosition.right,
                showLegends: true,
                legendShape: BoxShape.circle,
                legendTextStyle: TextStyle(fontSize: 12),
              ),
              chartValuesOptions: ChartValuesOptions(
                showChartValueBackground: true,
                showChartValues: true,
                showChartValuesInPercentage: true,
                showChartValuesOutside: false,
                decimalPlaces: 1,
              ),
            ),
             SizedBox(height: 30),
             
            Text(
              "All Projects",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color: themeColor),
              textAlign: TextAlign.center,
            ),
                         SizedBox(height: 10),

                      Padding(
                        padding: EdgeInsets.only(left: 20,right: 20),
                                      child: ListView.builder(
                                        physics: NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemCount: allProjects.length,
                                        itemBuilder: (context, index) {
                                          final project = allProjects[index];
                                          return GestureDetector(
                                            onTap: ()
                                            {
                                               Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
                        return BlocProvider(
                          create: (context)=>InboxScreenViewBloc(context: context,mainMasterDataModel: null),
                          child:   ProjectDetailScreen() ,
                        );
                      }), (route) => true) ;
                                            },
                                            child: Card(
                                              shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(15),
                                              ),
                                              elevation: 3,
                                              margin: const EdgeInsets.symmetric(vertical: 8),
                                              child: ListTile(
                                                                    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                                                    leading: Icon(
                                                                      project['icon'],
                                                                      color: project['color'],
                                                                      size: 30,
                                                                    ),
                                                                    title: Text(
                                                                      project['name'],
                                                                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                                                    ),
                                                                    subtitle: Text(
                                                                      "Status: ${project['status']}",
                                                                      style: TextStyle(
                                                                        color: Colors.grey[600],
                                                                        fontWeight: FontWeight.w500,
                                                                      ),
                                                                    ),
                                                                    trailing: Container(
                                                                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                                                      decoration: BoxDecoration(
                                                                        color: project['color'].withOpacity(0.2),
                                                                        borderRadius: BorderRadius.circular(10),
                                                                      ),
                                                                      child: Text(
                                                                        project['status'],
                                                                        style: TextStyle(
                                                                          color: project['color'],
                                                                          fontWeight: FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                    ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),)
                      


              
                ],
              ),
            ),
                 floatingActionButton: FloatingActionButton(
        onPressed: openAddProjectDialog,
        backgroundColor:  themeColor,
        child: Icon(Icons.add),
      ),
            );
        },),);
  }

  
  logoutDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context)
        {
          return AlertDialog(
            title: const Text("Logout"),
            titleTextStyle:
            const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black, fontSize: 20),
            actionsOverflowButtonSpacing: 20,
            actions: [
              ElevatedButton(onPressed: () {
                
                Navigator.pop(context);

              }, child: const Text("No")),
              ElevatedButton(onPressed: () {
                encryptedSharedPreferences.clear().then((bool success) {
                  if (success) {
                    Navigator.pushAndRemoveUntil(
                        context, MaterialPageRoute(builder: (_) {
                      return BlocProvider(
                        create: (context) => LoginScreenBloc(context: context),
                        child: const LoginScreen(),
                      );
                    }), (route) => false);
                  } else {
                    print('fail');
                  }
                });
              }, child: const Text("Yes")),
            ],
            content: const Text("Do you want Logout!"),
          );
        });
  }


}
