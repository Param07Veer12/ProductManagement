class ScanHistoryModel {
    ScanHistoryModel({
        required this.status,
        required this.message,
        required this.data,
    });

    final int? status;
    final String? message;
    final List<Datum> data;

    factory ScanHistoryModel.fromJson(Map<String, dynamic> json){ 
        return ScanHistoryModel(
            status: json["status"],
            message: json["message"],
            data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        );
    }

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data.map((x) => x?.toJson()).toList(),
    };

}

class Datum {
    Datum({
        required this.jsonId,
        required this.jsonDate,
        required this.invoiceNo,
        required this.invoiceDate,
        required this.invoiceParty,
        required this.invoiceJson,
    });

    final String? jsonId;
    final String? jsonDate;
    final String? invoiceNo;
    final String? invoiceDate;
    final String? invoiceParty;
    final String? invoiceJson;

    factory Datum.fromJson(Map<String, dynamic> json){ 
        return Datum(
            jsonId: json["jsonId"],
            jsonDate: json["jsonDate"],
            invoiceNo: json["invoiceNo"],
            invoiceDate: json["invoiceDate"],
            invoiceParty: json["invoiceParty"],
            invoiceJson: json["invoiceJson"],
        );
    }

    Map<String, dynamic> toJson() => {
        "jsonId": jsonId,
        "jsonDate": jsonDate,
        "invoiceNo": invoiceNo,
        "invoiceDate": invoiceDate,
        "invoiceParty": invoiceParty,
        "invoiceJson": invoiceJson,
    };

}
