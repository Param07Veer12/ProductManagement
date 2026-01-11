import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/screens/inbox_screen/inbox_bloc/inbox_bloc.dart';
import 'package:product_management/screens/inbox_screen/model/inbox_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:product_management/screens/scan_history/model/inbox_model.dart';

import '../../../utils/common_widgets/app_bar.dart';
import '../../../utils/common_widgets/colors_used/colors_used.dart';
import '../../../utils/common_widgets/constants.dart';
import '../inbox_bloc/inbox_state.dart';

class InboxCell extends StatelessWidget {
  InboxCell({Key? key, required this.index, required this.inboxList})
      : super(key: key);
  final int index;
  final List<Datum>  inboxList;

  @override
  Widget build(BuildContext context) {
    return dataView(context: context, index: index, inboxList: inboxList);
  }

  Widget dataView({
    required BuildContext context,
    required int index,
    required List<Datum> inboxList,
  }) {
    return Padding(
      padding: EdgeInsets.only(left: 4, right: 4),
      child: Card(
        child: Container(

          child: Stack(
            children: [


              Container(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                child: dataContainer(
                    index: index, inboxList: inboxList, context: context),
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget dataContainer(
      {required int index, required List<Datum> inboxList, required BuildContext context}) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Column(
        children: [
          invoiceView(
              context: context,
              invoiceDate: inboxList[index].invoiceDate ?? "N/A" ,
              invoiceParty:inboxList[index].invoiceParty ?? "N/A",
               invoiceNo: ( inboxList[index].invoiceNo ?? "N/A")),

        
// submissionView(city:inboxList[index].totalAmount.toString() ,context: context ),
          SizedBox(height: 10,),
        




        ],
      ),
    );
  }

  

  Widget invoiceView(
      {required String invoiceDate,required String invoiceParty, required String invoiceNo, required BuildContext context}) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    width: (MediaQuery
                        .of(context)
                        .size
                        .width - 40) / 2,
                    padding: EdgeInsets.only(right: 5),
                    child: Text( (index + 1).toString() + ". " + "Invoice Number", style: GoogleFonts.lato(
                        fontSize: 15, color: themeColor))),
                Flexible(
                    child: Container(
                        alignment: Alignment.centerRight,
                        width: (MediaQuery
                            .of(context)
                            .size
                            .width - 40) / 2,
                        child: Text(invoiceNo, textAlign: TextAlign.right,
                            style: GoogleFonts.lato(
                                fontSize: 15, color: Colors.black)))),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    width: (MediaQuery
                        .of(context)
                        .size
                        .width - 40) / 2,
                    padding: EdgeInsets.only(right: 5,left: 17),
                    child: Text("Invoice Party", style: GoogleFonts.lato(
                        fontSize: 15, color: themeColor))),
                Flexible(
                    child: Container(
                        alignment: Alignment.centerRight,
                        width: (MediaQuery
                            .of(context)
                            .size
                            .width - 40) / 2,
                        child: Text(invoiceParty, textAlign: TextAlign.right,
                            style: GoogleFonts.lato(
                                fontSize: 15, color: Colors.black)))),
              ],
            ),
             
          ),
     

     
           
            Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    width: (MediaQuery
                        .of(context)
                        .size
                        .width - 40) / 2,
                    padding: EdgeInsets.only(right: 5,left: 17),
                    child: Text("Invoice Date", style: GoogleFonts.lato(
                        fontSize: 15, color: themeColor))),
                Flexible(
                    child: Container(
                        alignment: Alignment.centerRight,
                        width: (MediaQuery
                            .of(context)
                            .size
                            .width - 40) / 2,
                        child: Text(invoiceDate, textAlign: TextAlign.right,
                            style: GoogleFonts.lato(
                                fontSize: 15, color: Colors.black)))),
              ],
            ),
             
          ),

        ],
      ),
    );
  }




  Widget divider() {
    return Container(
      height: 1,
      color: Colors.grey.shade300,
    );
  }
}
