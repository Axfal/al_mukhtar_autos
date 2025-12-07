class VehicleSearchModel {
  String? status;
  int? count;
  List<Data>? data;

  VehicleSearchModel({this.status, this.count, this.data});

  VehicleSearchModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    count = json['count'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['count'] = this.count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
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
