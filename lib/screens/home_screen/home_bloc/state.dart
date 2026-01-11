

 import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/utils/common_widgets/constants.dart';


class HomeViewState {
  HomeViewState( {this.logout = false,this.userName,this.success = false, this.isError = false, this.errorMessage = "", this.masterDataModel
  });

  bool success = false;
  final bool isError;
  final String? errorMessage;
    final String? userName;
     bool logout = false;

  final InvoiceModel? masterDataModel;


  HomeViewState copyWith({
    bool? success,
        bool? logout,

    bool? isError,
    String? errorMessage,
    String? userName,
    InvoiceModel? masterDataModel,

  }) {
    return HomeViewState(
        success : success ?? this.success,
        isError: isError ?? this.isError,
        errorMessage: errorMessage ?? this.errorMessage,
        masterDataModel:masterDataModel?? this.masterDataModel,
        userName : userName ?? this.userName,
        logout : logout ?? this.logout
    );
  }

}