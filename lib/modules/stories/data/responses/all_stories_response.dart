import 'package:shop/data/models/product_model.dart';
import 'package:shop/modules/stories/data/models/one_story_model.dart';

class AllStories {
  List<StoryItemResponse>? data;
  Meta? meta;

  AllStories({this.data, this.meta});

  AllStories.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <StoryItemResponse>[];
      json['data'].forEach((v) {
        data!.add(StoryItemResponse.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
}

class StoryItemResponse {
  int? id;
  int? productId;
  int? userId;
  String? videoPath;
  int? views;
  ProductModel? product;
  User? user;

  StoryItemResponse({this.id, this.productId, this.userId, this.videoPath, this.views, this.product, this.user});

  StoryItemResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    userId = json['user_id'];
    videoPath = json['video_path']; //todo
    // videoPath = 'https://fabrics.germaniatek.net/storage/app/public/images/EDx0UOeFH9syGIqbWCPXo7EylLzssPCVKDuLDXCo.mp4';
    // videoPath = 'https://akmishity.s3.me-south-1.amazonaws.com/uploads/fabric_videos/157/file_17029905701981806490.mp4';
    // videoPath = 'https://video.fcai19-2.fna.fbcdn.net/v/t42.1790-2/409756704_1419235435639737_5510284156605099481_n.mp4?_nc_cat=100&ccb=1-7&_nc_sid=55d0d3&efg=eyJ2ZW5jb2RlX3RhZyI6InN2ZV9zZCJ9&_nc_ohc=Wbvpo-OFs6UAX9asNG2&tn=L4366lBTdY-BzNKU&_nc_rml=0&_nc_ht=video.fcai19-2.fna&oh=00_AfAELesCbBYHI_AHZ6uHBXIK_VXGXJddWd7k3-q57nA8kg&oe=6590771A';
    // videoPath = 'https://scontent.fcai19-2.fna.fbcdn.net/v/t50.33967-16/408222174_874828697479912_365276594724012583_n.mp4?_nc_cat=110&ccb=1-7&_nc_sid=55d0d3&efg=eyJ2ZW5jb2RlX3RhZyI6ImFzaWNfaHExX3NkX3Byb2dyZXNzaXZlIn0%3D&_nc_ohc=A7e7_7KQcOwAX_Gllw6&_nc_ht=scontent.fcai19-2.fna&oh=00_AfAanF5MsGExoAEVVrElEfWxDon6SQNuD-LKQuh77yi0Ew&oe=6582CA9E';
    views = json['views'];
    product = json['product'] != null ? ProductModel.fromJson(json['product']) : null;
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }
}

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? photo;
  String? userImagePath;

  User({this.id, this.firstName, this.lastName, this.photo, this.userImagePath});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    photo = json['photo'];
    userImagePath = json['user_image_path'];
  }
}

class Meta {
  int? currentPage;
  int? from;
  int? lastPage;
  String? path;
  int? perPage;
  int? to;
  int? total;

  Meta({this.currentPage, this.from, this.lastPage, this.path, this.perPage, this.to, this.total});

  Meta.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    from = json['from'];
    lastPage = json['last_page'];
    path = json['path'];
    perPage = json['per_page'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = currentPage;
    data['from'] = from;
    data['last_page'] = lastPage;
    data['path'] = path;
    data['per_page'] = perPage;
    data['to'] = to;
    data['total'] = total;
    return data;
  }
}

extension StoryItemResponseEx on StoryItemResponse? {
  OneStoryModel toOneStoryModel() {
    return OneStoryModel(
      id: this?.id ?? -1,
      viewsCount: this?.views ?? 0,
      productId: this?.product?.id ?? -1,
      productName: this?.product?.name ?? '',
      urlVideo: this?.videoPath,
      // urlVideo: 'https://fabrics.germaniatek.net/storage/app/public/images/EDx0UOeFH9syGIqbWCPXo7EylLzssPCVKDuLDXCo.mp4',
      username: "${this?.user?.firstName ?? ''} ${this?.user?.lastName ?? ''}",
      userAvatar: "${this?.user?.userImagePath ?? ''}/${this?.user?.photo ?? ''}",
    );
  }
}
