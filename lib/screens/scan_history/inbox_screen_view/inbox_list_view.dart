import 'dart:io';

import 'package:product_management/screens/home_screen/home_bloc/bloc.dart';
import 'package:product_management/screens/home_screen/home_view/view.dart';
import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/screens/inbox_screen/inbox_bloc/inbox_bloc.dart';
import 'package:product_management/screens/inbox_screen/inbox_screen_view/inbox_list_view.dart';
import 'package:product_management/screens/inbox_screen/model/inbox_model.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:product_management/utils/common_widgets/app_bar.dart';
import 'dart:convert';

import '../../../network/web_urls.dart';
import '../../../utils/common_widgets/colors_used/colors_used.dart';

import '../../../utils/common_widgets/constants.dart';
import '../inbox_bloc/inbox_bloc.dart';
import '../inbox_bloc/inbox_state.dart';
import 'inbox_view.dart';

class ScanList extends StatefulWidget {


 ScanList({Key? key})   : super(key: key);

  @override
  State<ScanList> createState() => _ScanListState();
}

class _ScanListState extends State<ScanList> {
  String namePerson = '';

    @override
  initState() {
    context.read<ScanHistoryViewBloc>().getScanData();

    // TODO: implement initState
    super.initState();
  }

    Future<void> _pullRefresh() async {

  }
  @override
  Widget build(BuildContext context) {

    return BlocListener<ScanHistoryViewBloc, ScanHistoryViewState>(
      listener: (context, state) {
      
         if (state.isError == true) {
          showToast(state.errorMessage ?? "Done");
        }


      },
      child: BlocBuilder<ScanHistoryViewBloc, ScanHistoryViewState>(
      builder: (context, state) {

        return
        Scaffold(appBar: AppBar(
                    backgroundColor: themeColor,
                    leading: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () =>      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
    return BlocProvider(
    create: (context)=>HomeViewBloc(context: context),
    child:  HomeViewPage() ,
    );
    }), (route) => false)
                    ),
                    title: Text("Scan History" ,style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),
                    centerTitle: true,
                  ),body: 


       
    Padding(
              padding: EdgeInsets.only(top: 20,bottom: 20,left: 20,right: 20,),
              child: state.scanhistorymodel != null ? 

                ListView.separated(
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 15);
                  },
                  itemCount: state.scanhistorymodel!.data!.length,
                  shrinkWrap: true,
                  itemBuilder: (context, i) {
                    return InkWell(
                          onTap: () {

    try {
              var jsonData =  json.decode(state.scanhistorymodel!.data[i].invoiceJson!);

     var _invoiceDataModel = InvoiceModel.fromJson(jsonData);
    if ( _invoiceDataModel != null)
    {
    //  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
    //                     return BlocProvider(
    //                       create: (context)=>InboxScreenViewBloc(context: context,mainMasterDataModel: _invoiceDataModel),
    //                       child:   MyInboxList(pickedImage : File("cec")!,fromhistory: true,) ,
    //                     );
    //                   }), (route) => true) ;
    }
    

  
    else
    {
   showToast("Invalid JSON");
    }
      }
    catch (e) {
    // Catch any error that occurs during decoding
       showToast("Error: Invalid JSON format. $e");

  }

                     

            
                        },
                        child: InboxCell(
                          index: i,
                          inboxList: (state.scanhistorymodel!.data ?? []) ,
                        ));
                  },
                )
 : Center(child:Text("Loading...")
              )
              )
          );}));

    
  }
}

