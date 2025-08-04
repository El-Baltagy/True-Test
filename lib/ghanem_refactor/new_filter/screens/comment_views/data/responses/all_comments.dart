
import '../../../../../../app/shared/model/base_pagination_response.dart';

class AllCommentsResponse {
  List<CommentResponseFromAll>? data;
  BasePaginationResponse? meta;

  AllCommentsResponse({this.data, this.meta});

  AllCommentsResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CommentResponseFromAll>[];
      json['data'].forEach((v) {
        data!.add(CommentResponseFromAll.fromJson(v));
      });
    }
    meta = json['meta'] != null ? BasePaginationResponse.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

enum CommentStatus { done, loading, error }

class CommentResponseFromAll {
  CommentStatus localStatus = CommentStatus.done;
  int? id;
  String? content;
  int? clipCommentId;
  int? videoClipId;
  int? userId;
  int? likesCount;
  bool? amILikedComment;
  UserOfComment? user;
  List<CommentResponseFromAll>? replies;
  String? createdAt;
  String? imagesPath;

  CommentResponseFromAll(
      {this.id,
      this.localStatus = CommentStatus.done,
      this.content,
      this.imagesPath,
      this.likesCount,
      this.clipCommentId,
      this.videoClipId,
      this.userId,
      this.user,
      this.replies,
      this.amILikedComment,
      this.createdAt});

  CommentResponseFromAll.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['comment'] ?? json['reply'];
    clipCommentId = json['clip_comment_id'];
    videoClipId = json['video_clip_id'];
    likesCount = json['likes_count'];
    imagesPath = json['images_path'];
    amILikedComment = json['is_like'] == 1;
    userId = json['user_id'];
    user = json['user'] != null ? UserOfComment.fromJson(json['user']) : null;
    if (json['replies'] != null) {
      replies = <CommentResponseFromAll>[];
      json['replies'].forEach((v) {
        replies!.add(CommentResponseFromAll.fromJson(v));
      });
    }
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['reply'] = content;
    data['is_like'] = (amILikedComment ?? false) ? 1 : 0;
    data['clip_comment_id'] = clipCommentId;
    data['video_clip_id'] = videoClipId;
    data['images_path'] = imagesPath;
    data['user_id'] = userId;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (replies != null) {
      data['replies'] = replies!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = createdAt;
    return data;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is CommentResponseFromAll && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class UserOfComment {
  int? id;
  String? firstName;
  String? lastName;
  String? userName;
  String? image;

  UserOfComment({this.id, this.firstName, this.image, this.lastName, this.userName});

  UserOfComment.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    userName = json['user_name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['image'] = image;
    data['last_name'] = lastName;
    return data;
  }
}

extension CommentResponseFromAllEx on CommentResponseFromAll? {
  // String getUserName() => "${this?.user?.firstName ?? ''} ${this?.user?.lastName ?? ''}";
  String getUserName() => this?.user?.userName ?? '';

  String? getImage() {
    if (this?.imagesPath == null && this?.user?.image == null) return null;
    return "${this?.imagesPath ?? ''}${this?.user?.image ?? ''}";
  }

  bool isReply() => this?.clipCommentId != null;
}
