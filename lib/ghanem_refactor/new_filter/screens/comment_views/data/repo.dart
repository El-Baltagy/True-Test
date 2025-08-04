import 'package:dartz/dartz.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/comment_views/data/responses/add_comment.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/comment_views/data/responses/add_reply.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/comment_views/data/responses/all_comments.dart';

import '../../../../../app/common/error_handler/failure.dart';
import '../../../../../app/services/shared_methods.dart';
import '../../../../../data/webservices/api_constants.dart';

abstract class DeenClipsCommentsRepo {
  Future<Either<Failure, AllCommentsResponse>> gatAllComments({required int clipId, required int page, int? specialCommentID});

  Future<Either<Failure, AddCommentResponse>> addComment({required int clipId, required String comment});

  Future<Either<Failure, AddReplyResponse>> addReplyToComment({required int clipId, required String reply, required String commentId});

  Future<Either<Failure, bool>> likeComment({required int commentId, required String key});
}

class DeenClipsCommentsImp implements DeenClipsCommentsRepo {
  @override
  Future<Either<Failure, AddCommentResponse>> addComment({required int clipId, required String comment}) async {
    return await handleResponse(
        endPoint: ApiConstants.recommendedStories,
        asObject: (e) => AddCommentResponse.fromJson(e),
        method: DioMethod.post,
        data: {"video_clip_id": clipId, "comment": comment});
  }

  @override
  Future<Either<Failure, AddReplyResponse>> addReplyToComment({required int clipId, required String reply, required String commentId}) async {
    return await handleResponse(
        endPoint: ApiConstants.recommendedStories,
        asObject: (e) => AddReplyResponse.fromJson(e),
        method: DioMethod.post,
        data: {"video_clip_id": clipId, "clip_comment_id": commentId, "reply": reply});
  }

  @override
  Future<Either<Failure, AllCommentsResponse>> gatAllComments({required int clipId, required int page, int? specialCommentID}) async {
    return await handleResponse(
      endPoint: ApiConstants.recommendedStories,
      asObject: (e) => AllCommentsResponse.fromJson(e),
      method: DioMethod.get,
      page: page,
      headers: {
        if (specialCommentID != null) "comment_id": specialCommentID,
      },
    );
  }

  @override
  Future<Either<Failure, bool>> likeComment({required int commentId, required String key}) async {
    return await handleResponse(
      endPoint: ApiConstants.recommendedStories,
      asObject: (e) => e["success"] ?? false,
      method: DioMethod.post,
      data: {key: commentId},
    );
  }
}
