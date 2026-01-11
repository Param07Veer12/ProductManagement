import 'dart:convert';

import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/screens/inbox_screen/inbox_bloc/inbox_event.dart';
import 'package:product_management/screens/inbox_screen/inbox_bloc/inbox_state.dart';
import 'package:product_management/screens/inbox_screen/model/inbox_model.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:product_management/screens/login_screen/sign_in_error/sign_in_error.dart';
import 'package:product_management/screens/scan_history/inbox_bloc/inbox_state.dart';
import 'package:product_management/screens/scan_history/model/inbox_model.dart';

import '../../../network/network_class.dart';
import '../../../network/network_response.dart';
import '../../../network/response_error.dart';
import '../../../network/web_urls.dart';
import '../../../utils/common_widgets/constants.dart';

class ScanHistoryViewBloc extends Bloc<InboxScreenViewEvent, ScanHistoryViewState> implements NetworkResponse   {
  ScanHistoryViewBloc({required BuildContext context}) : _context = context , super(ScanHistoryViewState()) {

  }      
      
  final EncryptedSharedPreferences encryptedSharedPreferences = EncryptedSharedPreferences();
final BuildContext _context;
  late ScanHistoryModel _scanHistoryModel;
  

 
    getScanData()
  async {
    await Future.delayed(const Duration(seconds: 2));

      // This is to simulate that above checking process

      NetworkClass.fromNetworkClass(apiGetInvoiceDetails, this, reqGetInvoiceDetails, {})
          .callGetServiceWithToken(_context, true);

  
  }
     @override
  void onHTTPError({required int requestCode, required String response}) {
    try {
      throw const ResponseError();
    } on ResponseError catch (e) {
      ;
    }
  }
  
  @override
  void onHTTPResponse({required int requestCode, required String response}) {
      switch (requestCode) {
      
          case reqGetInvoiceDetails:
          _scanHistoryModel = ScanHistoryModel.fromJson(jsonDecode(response));
          switch (_scanHistoryModel.status) {
            case 1:
              emit(state.copyWith(
                  success: true,
                  scanhistorymodel: _scanHistoryModel,
                  isError: false));
              break;
            default:
              throw  SignInError(_scanHistoryModel.message ?? "Unknown error occured.");
          }
          
        case reqSendLink:
         var responseData = jsonDecode(response);
          switch (responseData["ErrorCode"]) {
            case 0:
               emit(state.copyWith(success: true,
                  isError : false, errorMessage: responseData["ErrorMessage"]));

              break;
            case 1:
              emit(state.copyWith(success: false,
                  isError : true, errorMessage: responseData["ErrorMessage"]));

              break;
            default:
              print("error in response-------->");
            emit(state.copyWith(
                success: false,isError : true, errorMessage: responseData["ErrorMessage"]));
          }
          
            break;

  


      }
    
  }
  
  @override
  void onNoInternetAndServerError({required String message}) {
    // emit(state.copyWith(success: false,isError: true, errorMessage: message));
  }


}
