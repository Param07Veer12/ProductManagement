import 'dart:async';
import 'dart:convert';


import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../network/network_class.dart';
import '../../network/network_response.dart';
import '../../network/web_urls.dart';
import '../../screens/login_screen/sign_in_error/sign_in_error.dart';
import '../../utils/common_widgets/constants.dart';
import '../model/get_refresh_token.dart';

part 'splash_screen_event.dart';
part 'splash_screen_state.dart';

class SplashScreenBloc extends Bloc<SplashScreenEvent, SplashScreenState> implements NetworkResponse{
     

  SplashScreenBloc({required BuildContext context}) : _context = context,super( SplashScreenState()) {
    on<SplashScreenEvent>((event, emit) async {
      // TODO: implement event handler
      await Future.delayed(const Duration(
          seconds: 2)); // This is to simulate that above checking process

      // await Future.delayed(const Duration(seconds: 3)); // This is to simulate that above checking process
      emit(Loaded());
    });
  }
  final BuildContext _context;
  String? id;
  String? refreshToken;
  late GetRefreshData _getRefreshData;
  final EncryptedSharedPreferences encryptedSharedPreferences =
    EncryptedSharedPreferences();

  callRefreshApi()
  async {
    encryptedSharedPreferences.getString(ID).then((String value) {
      id = value;
    });

    Map<String, dynamic> map = {
        "UserId": id,
    };


    NetworkClass.fromNetworkClass(apiSecurityRefresh, this, reqSecurityRefresh, map)
        .callGetServiceWithToken(_context, true);


  }

  @override
  void onHTTPError({required int requestCode, required String response}) {
    // TODO: implement onHTTPError
  }

  @override
  void onHTTPResponse({required int requestCode, required String response}) {
    switch (requestCode) {
      case reqSecurityRefresh:
        _getRefreshData = GetRefreshData.fromJson(jsonDecode(response));
        switch (_getRefreshData.errorCode) {
          case 0:
            emit(state.copyWith(
                refreshData: _getRefreshData));

            break;
          default:
            print("error in response-------->");
            emit(state.copyWith(
                success: false,
                isError: true,
                errorMessage: _getRefreshData.errorMessage));
        }
    }
  }



  @override
  void onNoInternetAndServerError({required String message}) {
    // TODO: implement onNoInternetAndServerError
  }}
