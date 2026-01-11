class InboxModel {
  List<Data>? data;
  int? errorCode;
  String? errorMessage;

  InboxModel({this.data, this.errorCode, this.errorMessage});

  InboxModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    errorCode = json['ErrorCode'];
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['ErrorCode'] = this.errorCode;
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}

class Data {
  String? safCode;
  String? customerName;
  String? serviceType;
  String? city;
  String? subscriberUId;
  String? taskUId;
  String? classType;
  String? screenName;
  String? linkStatus;
  String? customerStatus;
  String? ContactPhoneNo;
  String? Photo;

  Data(
      {this.safCode,
      this.customerName,
      this.serviceType,
      this.city,
      this.subscriberUId,
      this.taskUId,
      this.classType,
      this.screenName,
      this.linkStatus,
      this.customerStatus,
      this.ContactPhoneNo,
      this.Photo,
      });

  Data.fromJson(Map<String, dynamic> json) {
    safCode = json['SafCode'];
    customerName = json['CustomerName'];
    serviceType = json['ServiceType'];
    city = json['City'];
    subscriberUId = json['SubscriberUId'];
    taskUId = json['TaskUId'];
    classType = json['ClassType'];
    screenName = json['ScreenName'];
    linkStatus = json['LinkStatus'];
    customerStatus = json['CustomerStatus'];
    ContactPhoneNo = json['ContactPhoneNo'];
    Photo = json['Photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SafCode'] = this.safCode;
    data['CustomerName'] = this.customerName;
    data['ServiceType'] = this.serviceType;
    data['City'] = this.city;
    data['SubscriberUId'] = this.subscriberUId;
    data['TaskUId'] = this.taskUId;
    data['ClassType'] = this.classType;
    data['ScreenName'] = this.screenName;
    data['LinkStatus'] = this.screenName;
    data['CustomerStatus'] = this.customerStatus;
    data['ContactPhoneNo'] = this.ContactPhoneNo;
    data['Photo'] = this.Photo;

    return data;
  }
}
