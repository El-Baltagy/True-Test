import 'package:shop/ghanem_refactor/new_filter/data/models/chat/one_chat.dart';

class SendMsgResponse {
  bool? success;
  List<OneChatMsg>? data;
  String? message;

  SendMsgResponse({this.success, this.data, this.message});

  SendMsgResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <OneChatMsg>[];
      json['data'].forEach((v) {
        data!.add(OneChatMsg.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}
