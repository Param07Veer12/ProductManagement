class InvoiceModel {
    InvoiceModel({
        required this.apiRequest,
        required this.document,
    });

    final ApiRequest? apiRequest;
    final Document? document;

    factory InvoiceModel.fromJson(Map<String, dynamic> json){ 
        return InvoiceModel(
            apiRequest: json["api_request"] == null ? null : ApiRequest.fromJson(json["api_request"]),
            document: json["document"] == null ? null : Document.fromJson(json["document"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "api_request": apiRequest?.toJson(),
        "document": document?.toJson(),
    };

}

class ApiRequest {
    ApiRequest({
        required this.error,
        required this.resources,
        required this.status,
        required this.statusCode,
        required this.url,
    });

    final Error? error;
    final List<String> resources;
    final String? status;
    final int? statusCode;
    final String? url;

    factory ApiRequest.fromJson(Map<String, dynamic> json){ 
        return ApiRequest(
            error: json["error"] == null ? null : Error.fromJson(json["error"]),
            resources: json["resources"] == null ? [] : List<String>.from(json["resources"]!.map((x) => x)),
            status: json["status"],
            statusCode: json["status_code"],
            url: json["url"],
        );
    }

    Map<String, dynamic> toJson() => {
        "error": error?.toJson(),
        "resources": resources.map((x) => x).toList(),
        "status": status,
        "status_code": statusCode,
        "url": url,
    };

}

class Error {
    Error({required this.json});
    final Map<String,dynamic> json;

    factory Error.fromJson(Map<String, dynamic> json){ 
        return Error(
        json: json
        );
    }

    Map<String, dynamic> toJson() => {
    };

}

class Document {
    Document({
        required this.id,
        required this.inference,
        required this.nPages,
        required this.name,
    });

    final String? id;
    final Inference? inference;
    final int? nPages;
    final String? name;

    factory Document.fromJson(Map<String, dynamic> json){ 
        return Document(
            id: json["id"],
            inference: json["inference"] == null ? null : Inference.fromJson(json["inference"]),
            nPages: json["n_pages"],
            name: json["name"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "inference": inference?.toJson(),
        "n_pages": nPages,
        "name": name,
    };

}

class Inference {
    Inference({
        required this.extras,
        required this.finishedAt,
        required this.isRotationApplied,
        required this.pages,
        required this.prediction,
        required this.processingTime,
        required this.product,
        required this.startedAt,
    });

    final Error? extras;
    final DateTime? finishedAt;
    final bool? isRotationApplied;
    final List<Page> pages;
    final InferencePrediction? prediction;
    final double? processingTime;
    final Product? product;
    final DateTime? startedAt;

    factory Inference.fromJson(Map<String, dynamic> json){ 
        return Inference(
            extras: json["extras"] == null ? null : Error.fromJson(json["extras"]),
            finishedAt: DateTime.tryParse(json["finished_at"] ?? ""),
            isRotationApplied: json["is_rotation_applied"],
            pages: json["pages"] == null ? [] : List<Page>.from(json["pages"]!.map((x) => Page.fromJson(x))),
            prediction: json["prediction"] == null ? null : InferencePrediction.fromJson(json["prediction"]),
            processingTime: json["processing_time"],
            product: json["product"] == null ? null : Product.fromJson(json["product"]),
            startedAt: DateTime.tryParse(json["started_at"] ?? ""),
        );
    }

    Map<String, dynamic> toJson() => {
        "extras": extras?.toJson(),
        "finished_at": finishedAt?.toIso8601String(),
        "is_rotation_applied": isRotationApplied,
        "pages": pages.map((x) => x?.toJson()).toList(),
        "prediction": prediction?.toJson(),
        "processing_time": processingTime,
        "product": product?.toJson(),
        "started_at": startedAt?.toIso8601String(),
    };

}

class Page {
    Page({
        required this.extras,
        required this.id,
        required this.orientation,
        required this.prediction,
    });

    final Error? extras;
    final int? id;
    final PageOrientation? orientation;
    final PagePrediction? prediction;

    factory Page.fromJson(Map<String, dynamic> json){ 
        return Page(
            extras: json["extras"] == null ? null : Error.fromJson(json["extras"]),
            id: json["id"],
            orientation: json["orientation"] == null ? null : PageOrientation.fromJson(json["orientation"]),
            prediction: json["prediction"] == null ? null : PagePrediction.fromJson(json["prediction"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "extras": extras?.toJson(),
        "id": id,
        "orientation": orientation?.toJson(),
        "prediction": prediction?.toJson(),
    };

}

class PageOrientation {
    PageOrientation({
        required this.value,
    });

    final int? value;

    factory PageOrientation.fromJson(Map<String, dynamic> json){ 
        return PageOrientation(
            value: json["value"],
        );
    }

    Map<String, dynamic> toJson() => {
        "value": value,
    };

}

class PagePrediction {
    PagePrediction({
        required this.billingAddress,
        required this.customerAddress,
        required this.customerCompanyRegistrations,
        required this.customerId,
        required this.customerName,
        required this.date,
        required this.documentType,
        required this.dueDate,
        required this.invoiceNumber,
        required this.lineItems,
        required this.locale,
        required this.orientation,
        required this.paymentDate,
        required this.poNumber,
        required this.referenceNumbers,
        required this.shippingAddress,
        required this.supplierAddress,
        required this.supplierCompanyRegistrations,
        required this.supplierEmail,
        required this.supplierName,
        required this.supplierPaymentDetails,
        required this.supplierPhoneNumber,
        required this.supplierWebsite,
        required this.taxes,
        required this.totalAmount,
        required this.totalNet,
        required this.totalTax,
    });

    final BillingAddress? billingAddress;
    final BillingAddress? customerAddress;
    final List<dynamic> customerCompanyRegistrations;
    final BillingAddress? customerId;
    final BillingAddress? customerName;
    final BillingAddress? date;
    final DocumentType? documentType;
    final BillingAddress? dueDate;
    final BillingAddress? invoiceNumber;
    final List<LineItem> lineItems;
    final Locale? locale;
    final PredictionOrientation? orientation;
    final BillingAddress? paymentDate;
    final BillingAddress? poNumber;
    final List<BillingAddress> referenceNumbers;
    final BillingAddress? shippingAddress;
    final BillingAddress? supplierAddress;
    final List<BillingAddress> supplierCompanyRegistrations;
    final BillingAddress? supplierEmail;
    final BillingAddress? supplierName;
    final List<dynamic> supplierPaymentDetails;
    final BillingAddress? supplierPhoneNumber;
    final BillingAddress? supplierWebsite;
    final List<dynamic> taxes;
    final BillingAddress? totalAmount;
    final BillingAddress? totalNet;
    final BillingAddress? totalTax;

    factory PagePrediction.fromJson(Map<String, dynamic> json){ 
        return PagePrediction(
            billingAddress: json["billing_address"] == null ? null : BillingAddress.fromJson(json["billing_address"]),
            customerAddress: json["customer_address"] == null ? null : BillingAddress.fromJson(json["customer_address"]),
            customerCompanyRegistrations: json["customer_company_registrations"] == null ? [] : List<dynamic>.from(json["customer_company_registrations"]!.map((x) => x)),
            customerId: json["customer_id"] == null ? null : BillingAddress.fromJson(json["customer_id"]),
            customerName: json["customer_name"] == null ? null : BillingAddress.fromJson(json["customer_name"]),
            date: json["date"] == null ? null : BillingAddress.fromJson(json["date"]),
            documentType: json["document_type"] == null ? null : DocumentType.fromJson(json["document_type"]),
            dueDate: json["due_date"] == null ? null : BillingAddress.fromJson(json["due_date"]),
            invoiceNumber: json["invoice_number"] == null ? null : BillingAddress.fromJson(json["invoice_number"]),
            lineItems: json["line_items"] == null ? [] : List<LineItem>.from(json["line_items"]!.map((x) => LineItem.fromJson(x))),
            locale: json["locale"] == null ? null : Locale.fromJson(json["locale"]),
            orientation: json["orientation"] == null ? null : PredictionOrientation.fromJson(json["orientation"]),
            paymentDate: json["payment_date"] == null ? null : BillingAddress.fromJson(json["payment_date"]),
            poNumber: json["po_number"] == null ? null : BillingAddress.fromJson(json["po_number"]),
            referenceNumbers: json["reference_numbers"] == null ? [] : List<BillingAddress>.from(json["reference_numbers"]!.map((x) => BillingAddress.fromJson(x))),
            shippingAddress: json["shipping_address"] == null ? null : BillingAddress.fromJson(json["shipping_address"]),
            supplierAddress: json["supplier_address"] == null ? null : BillingAddress.fromJson(json["supplier_address"]),
            supplierCompanyRegistrations: json["supplier_company_registrations"] == null ? [] : List<BillingAddress>.from(json["supplier_company_registrations"]!.map((x) => BillingAddress.fromJson(x))),
            supplierEmail: json["supplier_email"] == null ? null : BillingAddress.fromJson(json["supplier_email"]),
            supplierName: json["supplier_name"] == null ? null : BillingAddress.fromJson(json["supplier_name"]),
            supplierPaymentDetails: json["supplier_payment_details"] == null ? [] : List<dynamic>.from(json["supplier_payment_details"]!.map((x) => x)),
            supplierPhoneNumber: json["supplier_phone_number"] == null ? null : BillingAddress.fromJson(json["supplier_phone_number"]),
            supplierWebsite: json["supplier_website"] == null ? null : BillingAddress.fromJson(json["supplier_website"]),
            taxes: json["taxes"] == null ? [] : List<dynamic>.from(json["taxes"]!.map((x) => x)),
            totalAmount: json["total_amount"] == null ? null : BillingAddress.fromJson(json["total_amount"]),
            totalNet: json["total_net"] == null ? null : BillingAddress.fromJson(json["total_net"]),
            totalTax: json["total_tax"] == null ? null : BillingAddress.fromJson(json["total_tax"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "billing_address": billingAddress?.toJson(),
        "customer_address": customerAddress?.toJson(),
        "customer_company_registrations": customerCompanyRegistrations.map((x) => x).toList(),
        "customer_id": customerId?.toJson(),
        "customer_name": customerName?.toJson(),
        "date": date?.toJson(),
        "document_type": documentType?.toJson(),
        "due_date": dueDate?.toJson(),
        "invoice_number": invoiceNumber?.toJson(),
        "line_items": lineItems.map((x) => x?.toJson()).toList(),
        "locale": locale?.toJson(),
        "orientation": orientation?.toJson(),
        "payment_date": paymentDate?.toJson(),
        "po_number": poNumber?.toJson(),
        "reference_numbers": referenceNumbers.map((x) => x?.toJson()).toList(),
        "shipping_address": shippingAddress?.toJson(),
        "supplier_address": supplierAddress?.toJson(),
        "supplier_company_registrations": supplierCompanyRegistrations.map((x) => x?.toJson()).toList(),
        "supplier_email": supplierEmail?.toJson(),
        "supplier_name": supplierName?.toJson(),
        "supplier_payment_details": supplierPaymentDetails.map((x) => x).toList(),
        "supplier_phone_number": supplierPhoneNumber?.toJson(),
        "supplier_website": supplierWebsite?.toJson(),
        "taxes": taxes.map((x) => x).toList(),
        "total_amount": totalAmount?.toJson(),
        "total_net": totalNet?.toJson(),
        "total_tax": totalTax?.toJson(),
    };

}

class BillingAddress {
    BillingAddress({
        required this.confidence,
        required this.polygon,
        required this.value,
        required this.rawValue,
        required this.isComputed,
        required this.type,
        required this.pageId,
    });

    final double? confidence;
    final List<List<double>> polygon;
    final dynamic? value;
    final String? rawValue;
    final bool? isComputed;
    final String? type;
    final int? pageId;

    factory BillingAddress.fromJson(Map<String, dynamic> json){ 
        return BillingAddress(
            confidence: json["confidence"],
            polygon: json["polygon"] == null ? [] : List<List<double>>.from(json["polygon"]!.map((x) => x == null ? [] : List<double>.from(x!.map((x) => x)))),
            value: json["value"],
            rawValue: json["raw_value"],
            isComputed: json["is_computed"],
            type: json["type"],
            pageId: json["page_id"],
        );
    }

    Map<String, dynamic> toJson() => {
        "confidence": confidence,
        "polygon": polygon.map((x) => x.map((x) => x).toList()).toList(),
        "value": value,
        "raw_value": rawValue,
        "is_computed": isComputed,
        "type": type,
        "page_id": pageId,
    };

}

class DocumentType {
    DocumentType({
        required this.value,
    });

    final String? value;

    factory DocumentType.fromJson(Map<String, dynamic> json){ 
        return DocumentType(
            value: json["value"],
        );
    }

    Map<String, dynamic> toJson() => {
        "value": value,
    };

}

class LineItem {
    LineItem({
        required this.confidence,
        required this.description,
        required this.polygon,
        required this.productCode,
        required this.quantity,
        required this.taxAmount,
        required this.taxRate,
        required this.totalAmount,
        required this.unitMeasure,
        required this.unitPrice,
        required this.pageId,
    });

    final double? confidence;
    final String? description;
    final List<List<double>> polygon;
    final String? productCode;
    final double? quantity;
    final dynamic taxAmount;
    final dynamic taxRate;
    final double? totalAmount;
    final String? unitMeasure;
    final double? unitPrice;
    final int? pageId;

    factory LineItem.fromJson(Map<String, dynamic> json){ 
        return LineItem(
            confidence: json["confidence"],
            description: json["description"],
            polygon: json["polygon"] == null ? [] : List<List<double>>.from(json["polygon"]!.map((x) => x == null ? [] : List<double>.from(x!.map((x) => x)))),
            productCode: json["product_code"],
            quantity: json["quantity"],
            taxAmount: json["tax_amount"],
            taxRate: json["tax_rate"],
            totalAmount: json["total_amount"],
            unitMeasure: json["unit_measure"],
            unitPrice: json["unit_price"],
            pageId: json["page_id"],
        );
    }

    Map<String, dynamic> toJson() => {
        "confidence": confidence,
        "description": description,
        "polygon": polygon.map((x) => x.map((x) => x).toList()).toList(),
        "product_code": productCode,
        "quantity": quantity,
        "tax_amount": taxAmount,
        "tax_rate": taxRate,
        "total_amount": totalAmount,
        "unit_measure": unitMeasure,
        "unit_price": unitPrice,
        "page_id": pageId,
    };

}

class Locale {
    Locale({
        required this.confidence,
        required this.currency,
        required this.language,
    });

    final double? confidence;
    final String? currency;
    final String? language;

    factory Locale.fromJson(Map<String, dynamic> json){ 
        return Locale(
            confidence: json["confidence"],
            currency: json["currency"],
            language: json["language"],
        );
    }

    Map<String, dynamic> toJson() => {
        "confidence": confidence,
        "currency": currency,
        "language": language,
    };

}

class PredictionOrientation {
    PredictionOrientation({
        required this.confidence,
        required this.degrees,
    });

    final double? confidence;
    final int? degrees;

    factory PredictionOrientation.fromJson(Map<String, dynamic> json){ 
        return PredictionOrientation(
            confidence: json["confidence"],
            degrees: json["degrees"],
        );
    }

    Map<String, dynamic> toJson() => {
        "confidence": confidence,
        "degrees": degrees,
    };

}

class InferencePrediction {
    InferencePrediction({
        required this.billingAddress,
        required this.customerAddress,
        required this.customerCompanyRegistrations,
        required this.customerId,
        required this.customerName,
        required this.date,
        required this.documentType,
        required this.dueDate,
        required this.invoiceNumber,
        required this.lineItems,
        required this.locale,
        required this.paymentDate,
        required this.poNumber,
        required this.referenceNumbers,
        required this.shippingAddress,
        required this.supplierAddress,
        required this.supplierCompanyRegistrations,
        required this.supplierEmail,
        required this.supplierName,
        required this.supplierPaymentDetails,
        required this.supplierPhoneNumber,
        required this.supplierWebsite,
        required this.taxes,
        required this.totalAmount,
        required this.totalNet,
        required this.totalTax,
    });

    final BillingAddress? billingAddress;
    final BillingAddress? customerAddress;
    final List<dynamic> customerCompanyRegistrations;
    final BillingAddress? customerId;
    final BillingAddress? customerName;
    final BillingAddress? date;
    final DocumentType? documentType;
    final BillingAddress? dueDate;
    final BillingAddress? invoiceNumber;
    final List<LineItem> lineItems;
    final Locale? locale;
    final BillingAddress? paymentDate;
    final BillingAddress? poNumber;
    final List<BillingAddress> referenceNumbers;
    final BillingAddress? shippingAddress;
    final BillingAddress? supplierAddress;
    final List<BillingAddress> supplierCompanyRegistrations;
    final BillingAddress? supplierEmail;
    final BillingAddress? supplierName;
    final List<dynamic> supplierPaymentDetails;
    final BillingAddress? supplierPhoneNumber;
    final BillingAddress? supplierWebsite;
    final List<dynamic> taxes;
    final BillingAddress? totalAmount;
    final BillingAddress? totalNet;
    final BillingAddress? totalTax;

    factory InferencePrediction.fromJson(Map<String, dynamic> json){ 
        return InferencePrediction(
            billingAddress: json["billing_address"] == null ? null : BillingAddress.fromJson(json["billing_address"]),
            customerAddress: json["customer_address"] == null ? null : BillingAddress.fromJson(json["customer_address"]),
            customerCompanyRegistrations: json["customer_company_registrations"] == null ? [] : List<dynamic>.from(json["customer_company_registrations"]!.map((x) => x)),
            customerId: json["customer_id"] == null ? null : BillingAddress.fromJson(json["customer_id"]),
            customerName: json["customer_name"] == null ? null : BillingAddress.fromJson(json["customer_name"]),
            date: json["date"] == null ? null : BillingAddress.fromJson(json["date"]),
            documentType: json["document_type"] == null ? null : DocumentType.fromJson(json["document_type"]),
            dueDate: json["due_date"] == null ? null : BillingAddress.fromJson(json["due_date"]),
            invoiceNumber: json["invoice_number"] == null ? null : BillingAddress.fromJson(json["invoice_number"]),
            lineItems: json["line_items"] == null ? [] : List<LineItem>.from(json["line_items"]!.map((x) => LineItem.fromJson(x))),
            locale: json["locale"] == null ? null : Locale.fromJson(json["locale"]),
            paymentDate: json["payment_date"] == null ? null : BillingAddress.fromJson(json["payment_date"]),
            poNumber: json["po_number"] == null ? null : BillingAddress.fromJson(json["po_number"]),
            referenceNumbers: json["reference_numbers"] == null ? [] : List<BillingAddress>.from(json["reference_numbers"]!.map((x) => BillingAddress.fromJson(x))),
            shippingAddress: json["shipping_address"] == null ? null : BillingAddress.fromJson(json["shipping_address"]),
            supplierAddress: json["supplier_address"] == null ? null : BillingAddress.fromJson(json["supplier_address"]),
            supplierCompanyRegistrations: json["supplier_company_registrations"] == null ? [] : List<BillingAddress>.from(json["supplier_company_registrations"]!.map((x) => BillingAddress.fromJson(x))),
            supplierEmail: json["supplier_email"] == null ? null : BillingAddress.fromJson(json["supplier_email"]),
            supplierName: json["supplier_name"] == null ? null : BillingAddress.fromJson(json["supplier_name"]),
            supplierPaymentDetails: json["supplier_payment_details"] == null ? [] : List<dynamic>.from(json["supplier_payment_details"]!.map((x) => x)),
            supplierPhoneNumber: json["supplier_phone_number"] == null ? null : BillingAddress.fromJson(json["supplier_phone_number"]),
            supplierWebsite: json["supplier_website"] == null ? null : BillingAddress.fromJson(json["supplier_website"]),
            taxes: json["taxes"] == null ? [] : List<dynamic>.from(json["taxes"]!.map((x) => x)),
            totalAmount: json["total_amount"] == null ? null : BillingAddress.fromJson(json["total_amount"]),
            totalNet: json["total_net"] == null ? null : BillingAddress.fromJson(json["total_net"]),
            totalTax: json["total_tax"] == null ? null : BillingAddress.fromJson(json["total_tax"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "billing_address": billingAddress?.toJson(),
        "customer_address": customerAddress?.toJson(),
        "customer_company_registrations": customerCompanyRegistrations.map((x) => x).toList(),
        "customer_id": customerId?.toJson(),
        "customer_name": customerName?.toJson(),
        "date": date?.toJson(),
        "document_type": documentType?.toJson(),
        "due_date": dueDate?.toJson(),
        "invoice_number": invoiceNumber?.toJson(),
        "line_items": lineItems.map((x) => x?.toJson()).toList(),
        "locale": locale?.toJson(),
        "payment_date": paymentDate?.toJson(),
        "po_number": poNumber?.toJson(),
        "reference_numbers": referenceNumbers.map((x) => x?.toJson()).toList(),
        "shipping_address": shippingAddress?.toJson(),
        "supplier_address": supplierAddress?.toJson(),
        "supplier_company_registrations": supplierCompanyRegistrations.map((x) => x?.toJson()).toList(),
        "supplier_email": supplierEmail?.toJson(),
        "supplier_name": supplierName?.toJson(),
        "supplier_payment_details": supplierPaymentDetails.map((x) => x).toList(),
        "supplier_phone_number": supplierPhoneNumber?.toJson(),
        "supplier_website": supplierWebsite?.toJson(),
        "taxes": taxes.map((x) => x).toList(),
        "total_amount": totalAmount?.toJson(),
        "total_net": totalNet?.toJson(),
        "total_tax": totalTax?.toJson(),
    };

}

class Product {
    Product({
        required this.features,
        required this.name,
        required this.type,
        required this.version,
    });

    final List<String> features;
    final String? name;
    final String? type;
    final String? version;

    factory Product.fromJson(Map<String, dynamic> json){ 
        return Product(
            features: json["features"] == null ? [] : List<String>.from(json["features"]!.map((x) => x)),
            name: json["name"],
            type: json["type"],
            version: json["version"],
        );
    }

    Map<String, dynamic> toJson() => {
        "features": features.map((x) => x).toList(),
        "name": name,
        "type": type,
        "version": version,
    };

}
