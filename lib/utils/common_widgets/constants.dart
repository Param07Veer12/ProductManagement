

 import 'package:flutter/cupertino.dart';




const String dropdownItemsText = "Select Model Name";
const String dropdownSchemTypeText = "Select Scheme Type";

const String ID = "id";
 const String USER_NAME = "userName";
 const String ROLE_CODE = "roleCode";
 const String BRANCH_CODE = "branchCode";
 const String FULL_NAME = "fullName";
 const String EMAIL_ID = "emailId";
 const String MOBILE_NO = "mobileNo";
 const String STATUS = "status";
 const String STATUS_NAME = "statusName";
 const String LAT = "lat";
 const String LONG = "long";

 const String LOC_REF_ID = "locationReferanceId";
 const String ACCESS_TOKEN = "token";
 const String API_REFRESH = "apiRefresh";
 const String EXPIRE_IN = "expireIn";
 const String TOKEN_TYPE = "tokenType";
 const String RESP_CODE = "responseCode";
 const String RESP_MESS = "responseMessage";
  late MasterDataModel? mainMasterDataModel;
  const userIcon = "assets/images/user_icon.png";
 Size size = WidgetsBinding.instance.window.physicalSize;
 double widthScreen = size.width;
 double heightScreen = size.height;
const  Map<String, dynamic> userExtraInfoMap = {
    "deviceId": "",
    "deviceName": "",
    "appVersion": "",
    "osType": "",
    "osVersion": "",
    "osVersionName": "",
    "ipAddress": "",
    "language": "",
    "screenName": "",
    "networkType": "",
    "networkOperator": "",
    "timeCaptured": "",
    "channel": "",
    "browser": "",
    "browserVersion": ""
      };






 class MenusModel {
   ResponseData? responseData;
   String? responseCode;
   String? responseMessage;

   MenusModel({this.responseData, this.responseCode, this.responseMessage});

   MenusModel.fromJson(Map<String, dynamic> json) {
     responseData = json['responseData'] != null
         ? new ResponseData.fromJson(json['responseData'])
         : null;
     responseCode = json['responseCode'];
     responseMessage = json['responseMessage'];
   }

   Map<String, dynamic> toJson() {
     final Map<String, dynamic> data = new Map<String, dynamic>();
     if (this.responseData != null) {
       data['responseData'] = this.responseData!.toJson();
     }
     data['responseCode'] = this.responseCode;
     data['responseMessage'] = this.responseMessage;
     return data;
   }
 }

 class ResponseData {
   List<RightMenus>? rightMenus;
   List<TopMenus>? topMenus;
   List<BottomMenus>? bottomMenus;
   List<Banners>? banners;

   ResponseData(
       {this.rightMenus, this.topMenus, this.bottomMenus, this.banners});

   ResponseData.fromJson(Map<String, dynamic> json) {
     if (json['rightMenus'] != null) {
       rightMenus = <RightMenus>[];
       json['rightMenus'].forEach((v) {
         rightMenus!.add(new RightMenus.fromJson(v));
       });
     }
     if (json['topMenus'] != null) {
       topMenus = <TopMenus>[];
       json['topMenus'].forEach((v) {
         topMenus!.add(new TopMenus.fromJson(v));
       });
     }
     if (json['bottomMenus'] != null) {
       bottomMenus = <BottomMenus>[];
       json['bottomMenus'].forEach((v) {
         bottomMenus!.add(new BottomMenus.fromJson(v));
       });
     }
     if (json['banners'] != null) {
       banners = <Banners>[];
       json['banners'].forEach((v) {
         banners!.add(new Banners.fromJson(v));
       });
     }
   }

   Map<String, dynamic> toJson() {
     final Map<String, dynamic> data = new Map<String, dynamic>();
     if (this.rightMenus != null) {
       data['rightMenus'] = this.rightMenus!.map((v) => v.toJson()).toList();
     }
     if (this.topMenus != null) {
       data['topMenus'] = this.topMenus!.map((v) => v.toJson()).toList();
     }
     if (this.bottomMenus != null) {
       data['bottomMenus'] = this.bottomMenus!.map((v) => v.toJson()).toList();
     }
     if (this.banners != null) {
       data['banners'] = this.banners!.map((v) => v.toJson()).toList();
     }
     return data;
   }
 }

 class RightMenus {
   int? id;
   String? menuTitle;
   int? menuParentId;
   String? icoPath;
   String? destinationPath;
   int? orderNumber;

   RightMenus(
       {this.id,
         this.menuTitle,
         this.menuParentId,
         this.icoPath,
         this.destinationPath,
         this.orderNumber});

   RightMenus.fromJson(Map<String, dynamic> json) {
     id = json['id'];
     menuTitle = json['menuTitle'];
     menuParentId = json['menuParentId'];
     icoPath = json['icoPath'];
     destinationPath = json['destinationPath'];
     orderNumber = json['orderNumber'];
   }

   Map<String, dynamic> toJson() {
     final Map<String, dynamic> data = new Map<String, dynamic>();
     data['id'] = this.id;
     data['menuTitle'] = this.menuTitle;
     data['menuParentId'] = this.menuParentId;
     data['icoPath'] = this.icoPath;
     data['destinationPath'] = this.destinationPath;
     data['orderNumber'] = this.orderNumber;
     return data;
   }
 }
 class MenuModel {
   MenuModel({
     required this.responseData,
     required this.responseCode,
     required this.responseMessage,
   });
   late final ResponseData responseData;
   late final String responseCode;
   late final String responseMessage;

   MenuModel.fromJson(Map<String, dynamic> json){
     responseData = ResponseData.fromJson(json['responseData']);
     responseCode = json['responseCode'];
     responseMessage = json['responseMessage'];
   }

   Map<String, dynamic> toJson() {
     final _data = <String, dynamic>{};
     _data['responseData'] = responseData.toJson();
     _data['responseCode'] = responseCode;
     _data['responseMessage'] = responseMessage;
     return _data;
   }
 }


 class TopMenus {
   TopMenus({
     required this.id,
     required this.menuTitle,
     required this.menuParentId,
     required this.icoPath,
     required this.destinationPath,
     required this.orderNumber,
   });
   late final int id;
   late final String menuTitle;
   late final int menuParentId;
   late final String icoPath;
   late final String destinationPath;
   late final int orderNumber;

   TopMenus.fromJson(Map<String, dynamic> json){
     id = json['id'];
     menuTitle = json['menuTitle'];
     menuParentId = json['menuParentId'];
     icoPath = json['icoPath'];
     destinationPath = json['destinationPath'];
     orderNumber = json['orderNumber'];
   }

   Map<String, dynamic> toJson() {
     final _data = <String, dynamic>{};
     _data['id'] = id;
     _data['menuTitle'] = menuTitle;
     _data['menuParentId'] = menuParentId;
     _data['icoPath'] = icoPath;
     _data['destinationPath'] = destinationPath;
     _data['orderNumber'] = orderNumber;
     return _data;
   }
 }

 class BottomMenus {
   BottomMenus({
     required this.id,
     required this.menuTitle,
     required this.menuParentId,
     required this.icoPath,
     required this.destinationPath,
     required this.orderNumber,
   });
   late final int id;
   late final String menuTitle;
   late final int menuParentId;
   late final String icoPath;
   late final String destinationPath;
   late final int orderNumber;

   BottomMenus.fromJson(Map<String, dynamic> json){
     id = json['id'];
     menuTitle = json['menuTitle'];
     menuParentId = json['menuParentId'];
     icoPath = json['icoPath'];
     destinationPath = json['destinationPath'];
     orderNumber = json['orderNumber'];
   }

   Map<String, dynamic> toJson() {
     final _data = <String, dynamic>{};
     _data['id'] = id;
     _data['menuTitle'] = menuTitle;
     _data['menuParentId'] = menuParentId;
     _data['icoPath'] = icoPath;
     _data['destinationPath'] = destinationPath;
     _data['orderNumber'] = orderNumber;
     return _data;
   }
 }

 class Banners {
   Banners({
     required this.id,
     required this.menuTitle,
     required this.menuParentId,
     required this.icoPath,
     required this.destinationPath,
     required this.orderNumber,
   });
   late final int id;
   late final String menuTitle;
   late final int menuParentId;
   late final String icoPath;
   late final String destinationPath;
   late final int orderNumber;

   Banners.fromJson(Map<String, dynamic> json){
     id = json['id'];
     menuTitle = json['menuTitle'];
     menuParentId = json['menuParentId'];
     icoPath = json['icoPath'];
     destinationPath = json['destinationPath'];
     orderNumber = json['orderNumber'];
   }

   Map<String, dynamic> toJson() {
     final _data = <String, dynamic>{};
     _data['id'] = id;
     _data['menuTitle'] = menuTitle;
     _data['menuParentId'] = menuParentId;
     _data['icoPath'] = icoPath;
     _data['destinationPath'] = destinationPath;
     _data['orderNumber'] = orderNumber;
     return _data;
   }
 }


 class SideMenuListModel {
   final String mainHeading;
   final String destinationPath;
   final int id;
   final String icon;

   List<SubMenuModel> subMenu;

   SideMenuListModel({required this.mainHeading,required this.destinationPath, required this.subMenu, required this.id, required this.icon});
 }

 class SubMenuModel{
   String subMenu;
   String code;
   String icon;
   String destinationPath;
   SubMenuModel({required this.subMenu,required this.code, required this.icon,required this.destinationPath});
 }

 


 class MasterDataModel {
  List<BillingCycle>? billingCycle;
  List<BusinessType>? businessType;
  List<BusinessType>? firstSituation;
  List<BusinessType>? gender;
  List<City>? city;
  List<BusinessType>? contactSituation;
  List<BusinessType>? nCPRSituation;
  List<BusinessType>? locality;
  List<BusinessType>? unitType;
  List<BusinessType>? proofId;
  List<BusinessType>? billingAddress;
  List<BusinessType>? installAddress;
  List<DND>? dnd;
  int? errorCode;
  String? errorMessage;

  MasterDataModel(
      {this.billingCycle,
      this.businessType,
      this.firstSituation,
      this.gender,
      this.city,
      this.contactSituation,
      this.nCPRSituation,
      this.locality,
      this.unitType,
      this.proofId,
      this.billingAddress,
      this.installAddress,
      this.dnd,
      this.errorCode,
      this.errorMessage});

  MasterDataModel.fromJson(Map<String, dynamic> json) {
    if (json['BillingCycle'] != null) {
      billingCycle = <BillingCycle>[];
      json['BillingCycle'].forEach((v) {
        billingCycle!.add(new BillingCycle.fromJson(v));
      });
    }
    if (json['BusinessType'] != null) {
      businessType = <BusinessType>[];
      json['BusinessType'].forEach((v) {
        businessType!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['FirstSituation'] != null) {
      firstSituation = <BusinessType>[];
      json['FirstSituation'].forEach((v) {
        firstSituation!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['Gender'] != null) {
      gender = <BusinessType>[];
      json['Gender'].forEach((v) {
        gender!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['City'] != null) {
      city = <City>[];
      json['City'].forEach((v) {
        city!.add(new City.fromJson(v));
      });
    }
    if (json['ContactSituation'] != null) {
      contactSituation = <BusinessType>[];
      json['ContactSituation'].forEach((v) {
        contactSituation!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['NCPRSituation'] != null) {
      nCPRSituation = <BusinessType>[];
      json['NCPRSituation'].forEach((v) {
        nCPRSituation!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['Locality'] != null) {
      locality = <BusinessType>[];
      json['Locality'].forEach((v) {
        locality!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['UnitType'] != null) {
      unitType = <BusinessType>[];
      json['UnitType'].forEach((v) {
        unitType!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['ProofId'] != null) {
      proofId = <BusinessType>[];
      json['ProofId'].forEach((v) {
        proofId!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['BillingAddress'] != null) {
      billingAddress = <BusinessType>[];
      json['BillingAddress'].forEach((v) {
        billingAddress!.add(new BusinessType.fromJson(v));
      });
    }
    if (json['InstallAddress'] != null) {
      installAddress = <BusinessType>[];
      json['InstallAddress'].forEach((v) {
        installAddress!.add(new BusinessType.fromJson(v));
      });
    }
     if (json['DND'] != null) {
      dnd = <DND>[];
      json['DND'].forEach((v) {
        dnd!.add(new DND.fromJson(v));
      });
    }
    
    errorCode = json['ErrorCode'];
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.billingCycle != null) {
      data['BillingCycle'] = this.billingCycle!.map((v) => v.toJson()).toList();
    }
    if (this.businessType != null) {
      data['BusinessType'] = this.businessType!.map((v) => v.toJson()).toList();
    }
    if (this.firstSituation != null) {
      data['FirstSituation'] =
          this.firstSituation!.map((v) => v.toJson()).toList();
    }
    if (this.gender != null) {
      data['Gender'] = this.gender!.map((v) => v.toJson()).toList();
    }
    if (this.city != null) {
      data['City'] = this.city!.map((v) => v.toJson()).toList();
    }
    if (this.contactSituation != null) {
      data['ContactSituation'] =
          this.contactSituation!.map((v) => v.toJson()).toList();
    }
    if (this.nCPRSituation != null) {
      data['NCPRSituation'] =
          this.nCPRSituation!.map((v) => v.toJson()).toList();
    }
    if (this.locality != null) {
      data['Locality'] = this.locality!.map((v) => v.toJson()).toList();
    }
    if (this.unitType != null) {
      data['UnitType'] = this.unitType!.map((v) => v.toJson()).toList();
    }
    if (this.proofId != null) {
      data['ProofId'] = this.proofId!.map((v) => v.toJson()).toList();
    }
    if (this.billingAddress != null) {
      data['BillingAddress'] =
          this.billingAddress!.map((v) => v.toJson()).toList();
    }
    if (this.installAddress != null) {
      data['InstallAddress'] =
          this.installAddress!.map((v) => v.toJson()).toList();
    }
      if (this.dnd != null) {
      data['DND'] =
          this.installAddress!.map((v) => v.toJson()).toList();
    }
    data['ErrorCode'] = this.errorCode;
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}

class BillingCycle {
  String? billPlain;
  String? description;
  String? serviceType;
  String? classType;

  BillingCycle(
      {this.billPlain, this.description, this.serviceType, this.classType});

  BillingCycle.fromJson(Map<String, dynamic> json) {
    billPlain = json['BillPlain'];
    description = json['Description'];
    serviceType = json['ServiceType'];
    classType = json['ClassType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['BillPlain'] = this.billPlain;
    data['Description'] = this.description;
    data['ServiceType'] = this.serviceType;
    data['ClassType'] = this.classType;
    return data;
  }
}

class BusinessType {
  String? code;
  String? description;
  String? classType;

  BusinessType({this.code, this.description, this.classType});

  BusinessType.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    description = json['Description'];
    classType = json['ClassType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Code'] = this.code;
    data['Description'] = this.description;
    data['ClassType'] = this.classType;
    return data;
  }
}
class DND {
  String? code;
  String? description;
  bool? isSelected = false;

  DND({this.code, this.description});

  DND.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    description = json['Description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Code'] = this.code;
    data['Description'] = this.description;
    return data;
  }
}

class City {
  String? cityCode;
  String? cityName;
  String? district;
  String? stateName;
  String? cityPin;

  City(
      {this.cityCode,
      this.cityName,
      this.district,
      this.stateName,
      this.cityPin});

  City.fromJson(Map<String, dynamic> json) {
    cityCode = json['CityCode'];
    cityName = json['CityName'];
    district = json['District'];
    stateName = json['StateName'];
    cityPin = json['CityPin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['CityCode'] = this.cityCode;
    data['CityName'] = this.cityName;
    data['District'] = this.district;
    data['StateName'] = this.stateName;
    data['CityPin'] = this.cityPin;
    return data;
  }
}
