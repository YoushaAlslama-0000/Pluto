class LogOutModel {
  String? data;
  bool? status;
  Null error;
  int? statusCode;

  LogOutModel({this.data, this.status, this.error, this.statusCode});

  LogOutModel.fromJson(Map<String, dynamic> json) {
    data = json['data'];
    status = json['status'];
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['data'] = this.data;
    data['status'] = this.status;
    data['error'] = this.error;
    data['statusCode'] = this.statusCode;
    return data;
  }
}
