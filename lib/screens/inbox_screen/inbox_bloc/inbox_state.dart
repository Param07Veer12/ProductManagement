import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/screens/inbox_screen/model/inbox_model.dart';

import '../../../utils/common_widgets/constants.dart';



class InboxScreenViewState {
  InboxScreenViewState({this.success = false, this.isError = false, this.errorMessage = "", this.inboxModel,this.mainMasterDataModel
  });

  bool success = false;
  final bool isError;
  final String? errorMessage;
  final InboxModel? inboxModel;
  final InvoiceModel? mainMasterDataModel;

  InboxScreenViewState copyWith({
    bool? success,
    bool? isError,
    String? errorMessage,
    InboxModel? inboxModel,
    InvoiceModel? mainMasterDataModel,

  }) {
    return InboxScreenViewState(
        success : success ?? this.success,
        isError: isError ?? this.isError,
        errorMessage: errorMessage ?? this.errorMessage,
        inboxModel:inboxModel?? this.inboxModel,
        mainMasterDataModel : mainMasterDataModel ?? this.mainMasterDataModel
    );
  }

}