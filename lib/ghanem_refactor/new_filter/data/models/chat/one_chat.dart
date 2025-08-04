import 'package:shop/ghanem_refactor/new_filter/screens/chat/chat_view_model.dart';
class OneChatResponse {
  bool? success;
  List<OneChatMsg>? data;
  String? message;

  OneChatResponse({this.success, this.data, this.message});

  OneChatResponse.fromJson(Map<String, dynamic> json) {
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

class OneChatMsg {
  int? id;
  int? from;
  int? to;
  String? message;
  Members? members;
  Product? product;
  int? unReadCount;
  int? isRead;
  String? createAt;
  int? sender;

  OneChatMsg(
      {this.id,
        this.from,
        this.to,
        this.message,
        this.members,
        this.product,
        this.unReadCount,
        this.isRead,
        this.createAt,
        this.sender});

  OneChatMsg.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    from = json['from'];
    to = json['to'];
    message = json['message'];
    members =
    json['members'] != null ? Members.fromJson(json['members']) : null;
    product =
    json['product'] != null ? Product.fromJson(json['product']) : null;
    unReadCount = json['un_read_count'];
    isRead = json['is_read'];
    createAt = json['create_at'];
    sender = json['sender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['from'] = from;
    data['to'] = to;
    data['message'] = message;
    if (members != null) {
      data['members'] = members!.toJson();
    }
    if (product != null) {
      data['product'] = product!.toJson();
    }
    data['un_read_count'] = unReadCount;
    data['is_read'] = isRead;
    data['create_at'] = createAt;
    data['sender'] = sender;
    return data;
  }
}

class Members {
  int? id;
  int? chatId;
  Member1? member1;
  Member1? member2;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Members(
      {this.id,
        this.chatId,
        this.member1,
        this.member2,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,});

  Members.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    chatId = json['chat_id'];
    member1 =
    json['member1'] != null ? Member1.fromJson(json['member1']) : null;
    member2 =
    json['member2'] != null ? Member1.fromJson(json['member2']) : null;
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['chat_id'] = chatId;
    if (member1 != null) {
      data['member1'] = member1!.toJson();
    }
    if (member2 != null) {
      data['member2'] = member2!.toJson();
    }
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }
}

class Member1 {
  int? id;
  String? firstName;
  String? lastName;
  String? photo;
  String? userImagePath;

  Member1(
      {this.id, this.firstName, this.lastName, this.photo, this.userImagePath});

  Member1.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    photo = json['photo'];
    userImagePath = json['user_image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['photo'] = photo;
    data['user_image_path'] = userImagePath;
    return data;
  }
}

class Product {
  int? id;
  String? name;
  String? images;

  Product({this.id, this.name, this.images});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    images = json['images'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['images'] = images;
    return data;
  }
}

extension Member1EX on Member1? {
  String? getProfileImage() {
    if (this?.photo == null || this?.userImagePath == null) return null;
    return "${this?.userImagePath}/${this?.photo}";
  }
  String? getFullName() {
    if (this?.firstName == null || this?.lastName == null) return null;
    return "${this?.firstName} ${this?.lastName}";
  }
}

extension MsgInfoEx on OneChatMsg {
  MsgInfo toMsgInfo() {
    return MsgInfo(
      msgId: id,
      time: createAt,
      isMe: sender == 1,
      msg: message,
      state: isRead == 0 ? MsgState.done : MsgState.received,
    );
  }
}
