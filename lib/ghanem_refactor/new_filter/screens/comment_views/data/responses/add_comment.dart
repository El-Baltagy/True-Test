
import 'all_comments.dart';

class AddCommentResponse {
  bool? success;
  CommentResponseFromAll? data;
  String? message;

  AddCommentResponse({this.success, this.data, this.message});

  AddCommentResponse.fromJson(Map<String, dynamic> json) {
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

