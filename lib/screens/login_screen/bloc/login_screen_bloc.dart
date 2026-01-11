import 'dart:convert';
import 'dart:io';

import 'package:product_management/network/network_response.dart';
import 'package:product_management/screens/login_screen/model/login_model.dart';
import 'package:product_management/screens/login_screen/sign_in_error/sign_in_error.dart';
import 'package:bloc/bloc.dart';
// import 'package:client_information/client_information.dart';
import 'package:flutter/cupertino.dart';

import '../../../../network/network_class.dart';
import '../../../../network/web_urls.dart';

part 'login_screen_event.dart';
part 'login_screen_state.dart';

class LoginScreenBloc extends Bloc<LoginScreenEvent, LoginScreenState>
    implements NetworkResponse {
  LoginScreenBloc({required BuildContext context})
      : _context = context,
        super(LoginScreenInitial());

  final BuildContext _context;
  late LoginModel _logInDataModel;

  void callLoginApi() async {
    // ClientInformation info = await ClientInformation.fetch();
    if (state.userName == "") {
      emit(state.copyWith(
          isError: true, errorMessage: "Please enter User name"));
    } else if (state.password == "") {
      emit(
          state.copyWith(isError: true, errorMessage: "Please enter password"));
    } else {
      Map<String, dynamic> map = {
          "userName": state.userName ?? "",
          "userPassword": state.password ?? "",
      };

      NetworkClass.fromNetworkClass(postLoginApi, this, reqPostLogin, map)
          .callPostService(_context, true);
    }
  }

  void onUserNameChange(String value) {
    final name = value;
    emit(state.copyWith(userName: name, isError: false, success: false));
  }

  void onPasswordChange(String value) {
    final pass = value;
    emit(state.copyWith(password: pass, isError: false, success: false));
  }

  void onPasswordVisibleChange(bool value) {
    emit(
        state.copyWith(passwordVisible: value, isError: false, success: false));
  }

  @override
  void onHTTPError({required int requestCode, required String response}) {
    // TODO: implement onHTTPError
  }

  @override
  void onHTTPResponse({required int requestCode, required String response}) {
    try {
      switch (requestCode) {
        case reqPostLogin:
          _logInDataModel = LoginModel.fromJson(jsonDecode(response));
          switch (_logInDataModel.code) {
            case 1:
            
              throw SignInError.fromStatus(_logInDataModel.code.toString(),
                  _logInDataModel.msg ?? "Username or Password is Incorrect.");
            case 0:
              emit(state.copyWith(
                  success: true,
                  logInDataModel: _logInDataModel,
                  isError: false));
              break;
            default:
              throw  SignInError(_logInDataModel.msg ?? "Username or Password is Incorrect.");
          }
      }
    } on SignInError catch (e) {
      emit(state.copyWith(isError: true, errorMessage: e.message));
    }
  }

  @override
  void onNoInternetAndServerError({required String message}) {
    emit(state.copyWith(isError: true, errorMessage: message));
  }
}
