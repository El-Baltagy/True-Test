class DefaultResponse {
  bool? success;
  dynamic message;
  dynamic data;

  DefaultResponse({this.message,this.success,this.data});

  DefaultResponse.fromJson(dynamic json) {
    message = json['message'];
    success = json['success'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['success'] = this.success;
    data['data'] = this.data;

    return data;
  }
}