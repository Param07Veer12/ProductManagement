

class GetRefreshData {
  String? token;
  String? version;
  int? errorCode;
  String? errorMessage;

  GetRefreshData({this.token, this.version, this.errorCode, this.errorMessage});

  GetRefreshData.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    version = json['Version'];
    errorCode = json['ErrorCode'];
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Token'] = this.token;
    data['Version'] = this.version;
    data['ErrorCode'] = this.errorCode;
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}