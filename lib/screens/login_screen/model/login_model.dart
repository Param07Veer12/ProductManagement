class LoginModel {
  int? code;
  String? userName;
  String? msg;
  String? token;

  LoginModel({this.code, this.userName, this.msg, this.token});

  LoginModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    userName = json['userName'];
    msg = json['msg'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['userName'] = this.userName;
    data['msg'] = this.msg;
    data['token'] = this.token;
    return data;
  }
}
