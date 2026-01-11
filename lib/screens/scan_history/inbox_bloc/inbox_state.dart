import 'package:product_management/screens/home_screen/model/invoice_model.dart';
import 'package:product_management/screens/inbox_screen/model/inbox_model.dart';
import 'package:product_management/screens/scan_history/model/inbox_model.dart';

import '../../../utils/common_widgets/constants.dart';



class ScanHistoryViewState {
  ScanHistoryViewState({this.success = false, this.isError = false, this.errorMessage = "", this.inboxModel,this.scanhistorymodel
  });

  bool success = false;
  final bool isError;
  final String? errorMessage;
  final InboxModel? inboxModel;
  final ScanHistoryModel? scanhistorymodel;

  ScanHistoryViewState copyWith({
    bool? success,
    bool? isError,
    String? errorMessage,
    InboxModel? inboxModel,
    ScanHistoryModel? scanhistorymodel,

  }) {
    return ScanHistoryViewState(
        success : success ?? this.success,
        isError: isError ?? this.isError,
        errorMessage: errorMessage ?? this.errorMessage,
        inboxModel:inboxModel?? this.inboxModel,
        scanhistorymodel : scanhistorymodel ?? this.scanhistorymodel
    );
  }

}