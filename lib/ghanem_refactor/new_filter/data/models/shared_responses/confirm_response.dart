class ConfirmResponse {
  bool? success;

  String? message;

  ConfirmResponse({this.success,   this.message});

  ConfirmResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];

    message = json['message'];
  }


}