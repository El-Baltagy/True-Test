
import 'all_comments.dart';

class AddReplyResponse {
  bool? success;
  CommentResponseFromAll? data;
  String? message;

  AddReplyResponse({this.success, this.data, this.message});

  AddReplyResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? CommentResponseFromAll.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}
