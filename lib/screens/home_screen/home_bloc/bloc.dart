import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:product_management/screens/home_screen/home_bloc/event.dart';
import 'package:product_management/screens/home_screen/home_bloc/state.dart';
import 'package:bloc/bloc.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../network/network_class.dart';
import '../../../network/network_response.dart';
import '../../../network/response_error.dart';
import '../../../network/web_urls.dart';
import '../../../utils/common_widgets/constants.dart';
import 'package:http/http.dart' as http;


class HomeViewBloc extends Bloc<HomeViewEvent, HomeViewState> implements NetworkResponse {
  HomeViewBloc({required BuildContext context}) : _context = context, super(HomeViewState()) {

  }
        final EncryptedSharedPreferences encryptedSharedPreferences =
      EncryptedSharedPreferences();
final BuildContext _context;
  late MasterDataModel _masterDataModel;
  late InvoiceModel _invoiceDataModel;


   getUsername()

  async {
    encryptedSharedPreferences.getString(USER_NAME).then((String name)  async {
   
            emit(state.copyWith(
                 userName: name));
    });
  }
     logout(bool value)
{
   
            emit(state.copyWith(
                 logout: value, success: false,isError : false,));

  }
  uploadPic(File image) async
  {
   
    NetworkClass.multipartNetworkClass(uploadDocumentSingle, this, requploadDocumentSingle, {}, ).
    callMultipartInvoiceApi(_context, true,listOfFiles:[MultipartParamAndFilePath(parameter: "document", filePath: image.path)]);

  }
     setInvoiceData()
  async {
   Map<String, dynamic> map = {
  "invoiceNo": _invoiceDataModel?.document?.inference?.prediction?.invoiceNumber?.value ?? "",
  "invoiceDate": _invoiceDataModel?.document?.inference?.prediction?.date?.value ?? "",
  "invoicePartyName": _invoiceDataModel?.document?.inference?.prediction?.supplierName?.value ?? "",
  "invoiceJson": jsonEncode(_invoiceDataModel!.toJson()),
        };

        print(_invoiceDataModel!.toJson().toString());
   
      // This is to simulate that above checking process
      NetworkClass.fromNetworkClass(apiTransactionInvoice, this, reqTransactionInvoice, map)
          .callPostServiceToken(_context, true);
  }

    String extractedData = '';

    Future<void> uploadImageToOCRAPI(File image, BuildContext context) async {
     showLoaderDialog(context);

    // Use Mindee's API or any other Invoice OCR API here
    final apiKey = 'a511973c9a9dd8929fdb460ec13a5664'; // Add your API key
    final url = Uri.parse('https://api.mindee.net/v1/products/mindee/invoices/v4/predict');
    
    var request = http.MultipartRequest('POST', url)
      ..headers['Authorization'] = 'Token $apiKey'
      ..files.add(await http.MultipartFile.fromPath('document', image.path));
    
    var response = await request.send();
    print(response.statusCode);
    if (response.statusCode == 201) {
      final responseData = await http.Response.fromStream(response);
      final jsonResponse = json.decode(responseData.body);
      _invoiceDataModel = InvoiceModel.fromJson(jsonResponse);

      
    // final suppliername = jsonResponse["document"]["inference"]["prediction"]["supplier_name"]["value"];
    // final invoiceNumber = jsonResponse["document"]["inference"]["prediction"]["invoice_number"]["value"];

    // final invoiceDate = jsonResponse["document"]["inference"]["prediction"]["date"]["value"];
Navigator.pop(context);
setInvoiceData();
        // Or parse specific fields

    } else {
      Navigator.pop(context);

                 emit(state.copyWith(logout: false,
                  success: false,isError : true, errorMessage: 'Error: Could not process the invoice.'));


    }
  }
    AlertDialog? alertDialog;
  bool isShowing = false;

   void showLoaderDialog(BuildContext context) {
    if (alertDialog != null && isShowing) {
      isShowing = false;
      Navigator.pop(context);
    }
    alertDialog = AlertDialog(
      elevation: 0,
      backgroundColor: Colors.white.withOpacity(0),
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(themeColor)),
        ],
      ),
    );
    showDialog(
      barrierDismissible: false,
      barrierColor: Colors.white.withOpacity(0),
      context: context,
      builder: (BuildContext context) {
        return alertDialog!;
      },
    );
  }

     @override
  void onHTTPError({required int requestCode, required String response}) {
    try {
      throw const ResponseError();
    } on ResponseError catch (e) {
      ;
    }
  }
   saveModel({required String response})
  async {
    final prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> map = jsonDecode(response);
    final masterModel = MasterDataModel.fromJson(map);
    String rawJson = jsonEncode(masterModel.toJson());
prefs.setString('MasterDataModel', rawJson);
  }
  @override
  void onHTTPResponse({required int requestCode, required String response}) {
      switch (requestCode) {
                case reqTransactionInvoice:
         var responseData = jsonDecode(response);
          switch (responseData["status"]) {
            case 1:
            
                       emit(state.copyWith(logout: false,
                  success: true,isError : false, errorMessage: 'Error: Could not process the invoice.',masterDataModel : _invoiceDataModel));

           
              break;
            default:
              print("error in response-------->");
              emit(state.copyWith(
                  success: false,isError : true, errorMessage: responseData["message"]));
          }
               
        //   switch (_masterDataModel.errorCode) {
        //     case 0:
        //     emit(state.copyWith(
        //          masterDataModel: _masterDataModel));
        // mainMasterDataModel = _masterDataModel;

        //       break;
        //     default:
        //       print("error in response-------->");
        //       emit(state.copyWith(
        //           success: false,isError : true, errorMessage: _masterDataModel.errorMessage));
        //   }

  


      }
    
  }
  
  @override
  void onNoInternetAndServerError({required String message}) {
    emit(state.copyWith(success: false,isError: true, errorMessage: message));
  }
}
