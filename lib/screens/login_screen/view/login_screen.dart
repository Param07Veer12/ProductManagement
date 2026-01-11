


import 'package:product_management/screens/home_screen/home_bloc/bloc.dart';
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../utils/common_widgets/app_logo.dart';
import '../../../utils/common_widgets/constants.dart';
import '../../../utils/common_widgets/custom_divider.dart';
import '../../../utils/common_widgets/label_heading.dart';
import '../../../utils/common_widgets/screen_heading.dart';
import '../../../utils/common_widgets/text_field_outline_border.dart';
import '../../home_screen/home_view/view.dart';
import '../../pop_up/view/pop_up_view.dart';
import '../bloc/login_screen_bloc.dart';

part 'login_page.dart';
part 'mobile_number_text_form_field.dart';
part 'password_text_form_field.dart';
part 'sign_in_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
       @override
   initState()  {
    // _determinePosition() ;
         _permission();
    // TODO: implement initState
    super.initState();
  
  }
    final EncryptedSharedPreferences encryptedSharedPreferences =
      EncryptedSharedPreferences();

       _permission() async{
         Map<Permission, PermissionStatus> statuses = await [
           Permission.location,
           Permission.storage,Permission.camera,
         ].request();
         print(statuses[Permission.location]);
       }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginScreenBloc, LoginScreenState>(
         listener: (context, state) {
     if (state.isError) {

              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpView(
                    popUpTitle: state.errorMessage??"",
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
            } else if (state.success) {

       encryptedSharedPreferences.setString(
           USER_NAME, state.logInDataModel?.userName ?? "");


       encryptedSharedPreferences.setString(
           ACCESS_TOKEN, state.logInDataModel?.token ?? "");
           Future.delayed(const Duration(seconds: 1)).then((val) {
               Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
                 return BlocProvider(
                   create: (context)=>HomeViewBloc(context: context),
                   child:const HomeViewPage() ,
                 );
               }), (route) => false);
    // Your logic here 
  });
     
         }
      },
      child:  Container(
        child: Scaffold(
          backgroundColor : Colors.yellow[50],

          body: Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                
                
                child: ListView(
                  
                  
                  padding: const EdgeInsets.all(0),
                  physics: const BouncingScrollPhysics(),
                  //mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomDivider(height: MediaQuery.of(context).size.height / 7),
                     const AppLogo(),
                    CustomDivider(height: MediaQuery.of(context).size.height / 15),
                    // const ScreenHeading(heading: "Login"),
                     const CustomDivider(height: 20),
                    const CustomDivider(height: 20),
                    const _SignInForm(),
                    const CustomDivider(height: 10),
                    // const _ForgetPassword(),
                  ],
                ),
              ),),
      ));
  }

}