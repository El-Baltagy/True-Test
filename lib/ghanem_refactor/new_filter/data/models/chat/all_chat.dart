import 'package:shop/ghanem_refactor/new_filter/screens/chat_list/chat_list_view_model.dart';

class AllChatResponse {
  bool? success;
  List<ChatInfo>? data;
  String? message;

  AllChatResponse({this.success, this.data, this.message});

  AllChatResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ChatInfo>[];
      json['data'].forEach((v) {
        data!.add(ChatInfo.fromJson(v));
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

class ChatInfo {
  int? id;
  int? from;
  int? to;
  String? message;
  Members? members;
  Product? product;
  int? unReadCount ;
  int? isRead;
  String? createAt;
  int? sender;

  ChatInfo({this.id, this.from, this.to, this.message, this.members, this.product, this.unReadCount, this.isRead, this.createAt, this.sender});

  ChatInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    from = json['from'];
    to = json['to'];
    message = json['message'];
    members = json['members'] != null ? Members.fromJson(json['members']) : null;
    product = json['product'] != null ? Product.fromJson(json['product']) : null;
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

  Members({this.id, this.chatId, this.member1, this.member2, this.deletedAt, this.createdAt, this.updatedAt});

  Members.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    chatId = json['chat_id'];
    member1 = json['member1'] != null ? Member1.fromJson(json['member1']) : null;
    member2 = json['member2'] != null ? Member1.fromJson(json['member2']) : null;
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

  Member1({this.id, this.firstName, this.lastName, this.photo, this.userImagePath});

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
  int? id,expire;
  String? name;
  String? images;

  Product({this.id, this.name, this.images});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    images = json['images'];
    expire = json['expire'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['images'] = images;
    data['expire'] = expire;
    return data;
  }
}

extension UserChatInfoEx on ChatInfo {
  // Member1? getOtherMember() => sender == 1 ? members?.member2 : members?.member1;
  int? getOtherMemberId() => sender == 1 ? to : from;

  Member1? getOtherMember() {
    if (members?.member1?.id == getOtherMemberId()) return members?.member1;
    return members?.member2;
  }

  String? getUserImg() {
    if (getOtherMember()?.userImagePath == null) return null;
    String fPath = getOtherMember()?.userImagePath ?? '';
    if (fPath.isNotEmpty) fPath += "/";
    return "$fPath${getOtherMember()?.photo}";
  }

  String? getFullName() {
    if (getOtherMember()?.firstName == null || getOtherMember()?.lastName == null) return null;
    return "${getOtherMember()?.firstName} ${getOtherMember()?.lastName}";
  }

  UserChatInfo toUserChatInfo() {
    return UserChatInfo(
      msgCount: unReadCount,
      expire: product?.expire ,
      // time: createdAt?.split("T")[0],
      time: createAt,
      lastMsg: message,
      // isRead: isRead == 1,
      isRead: (unReadCount ?? 0) <= 0,
      avatar: getUserImg(),
      name: getFullName(),
      productId: product?.id,
      userID: getOtherMember()?.id,
      productName: product?.name,
      productImage: product?.images,
    );
  }
}
