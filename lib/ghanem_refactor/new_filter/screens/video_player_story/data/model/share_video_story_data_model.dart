class ShareVideoStoryDataModel {
  String? storyId;
  String? productId;
  String? productName;
  String? videoPath;
  bool? storyIsLike;
  int? storyLikeNumberViews;
  String? storyNumberViews;
  int? userId;

  ShareVideoStoryDataModel({this.storyId, this.productId, this.productName,required this.userId, this.storyIsLike, this.videoPath, this.storyLikeNumberViews, this.storyNumberViews});

}