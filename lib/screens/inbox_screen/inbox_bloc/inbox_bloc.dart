import 'dart:convert';

import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/screens/inbox_screen/inbox_bloc/inbox_event.dart';
import 'package:product_management/screens/inbox_screen/inbox_bloc/inbox_state.dart';
import 'package:product_management/screens/inbox_screen/model/inbox_model.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/cupertino.dart';

import '../../../network/network_class.dart';
import '../../../network/network_response.dart';
import '../../../network/response_error.dart';
import '../../../network/web_urls.dart';
import '../../../utils/common_widgets/constants.dart';

class InboxScreenViewBloc extends Bloc<InboxScreenViewEvent, InboxScreenViewState> implements NetworkResponse   {
  InboxScreenViewBloc({required BuildContext context,required mainMasterDataModel}) : _context = context ,_mainMasterDataModel  = mainMasterDataModel, super(InboxScreenViewState()) {

  }      
      
  final EncryptedSharedPreferences encryptedSharedPreferences = EncryptedSharedPreferences();
final BuildContext _context;
final InvoiceModel? _mainMasterDataModel;
  late InboxModel _inboxModel;
  

   getInboxData()
  async {
          emit(state.copyWith(mainMasterDataModel: _mainMasterDataModel));
  }
    sendLinkApi(String taskId,String subscriberId)
  async {
     encryptedSharedPreferences.getString(LAT).then((String latitude) async {
      encryptedSharedPreferences.getString(LONG).then((String longitude) async {
    encryptedSharedPreferences.getString(ID).then((String id)  async {
      Map<String, dynamic> map = {
  "TaskUId": taskId,
  "SubscriberUId": subscriberId,
  "Latitude": latitude,
  "Longitude": longitude,
  "UserId": id
        };
   
      // This is to simulate that above checking process

      NetworkClass.fromNetworkClass(sendLink, this, reqSendLink, map)
          .callPostServiceToken(_context, true);

    });
        });
            });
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
        case reqTransactionInvoice:
         var responseData = jsonDecode(response);
          switch (responseData["status"]) {
            case 1:
            
          emit(state.copyWith(mainMasterDataModel: _mainMasterDataModel));

           
              break;
            default:
              print("error in response-------->");
              emit(state.copyWith(
                  success: false,isError : true, errorMessage: responseData["message"]));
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
