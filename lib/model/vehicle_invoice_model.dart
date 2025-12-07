class VehicleInvoiceModel {
  String? status;
  Data? data;
  String? issueDate;
  Company? company;

  VehicleInvoiceModel({this.status, this.data, this.issueDate, this.company});

  VehicleInvoiceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    issueDate = json['issue_date'];
    company =
    json['company'] != null ? new Company.fromJson(json['company']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['issue_date'] = this.issueDate;
    if (this.company != null) {
      data['company'] = this.company!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? customerName;
  String? contactNo;
  String? carName;
  String? carNo;
  String? oilName;
  String? currentReading;
  String? nextReading;
  String? note;
  String? dateReading;

  Data(
      {this.id,
        this.customerName,
        this.contactNo,
        this.carName,
        this.carNo,
        this.oilName,
        this.currentReading,
        this.nextReading,
        this.note,
        this.dateReading});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    customerName = json['customer_name'];
    contactNo = json['contact_no'];
    carName = json['car_name'];
    carNo = json['car_no'];
    oilName = json['oil_name'];
    currentReading = json['current_reading'];
    nextReading = json['next_reading'];
    note = json['note'];
    dateReading = json['date_reading'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['customer_name'] = this.customerName;
    data['contact_no'] = this.contactNo;
    data['car_name'] = this.carName;
    data['car_no'] = this.carNo;
    data['oil_name'] = this.oilName;
    data['current_reading'] = this.currentReading;
    data['next_reading'] = this.nextReading;
    data['note'] = this.note;
    data['date_reading'] = this.dateReading;
    return data;
  }
}

class Company {
  String? name;
  String? logoUrl;
  String? contact;
  String? address;
  String? note;

  Company({this.name, this.logoUrl, this.contact, this.address, this.note});

  Company.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    logoUrl = json['logo_url'];
    contact = json['contact'];
    address = json['address'];
    note = json['note'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['logo_url'] = this.logoUrl;
    data['contact'] = this.contact;
    data['address'] = this.address;
    data['note'] = this.note;
    return data;
  }
}
