import 'dart:async';
import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/cubit/comment_story_video_cubit/story_video_cubit.dart';

import '../../../../../../app/helpers/custom_toast.dart';
import '../../../../../../app/shared/base_cubit/bse_cubit.dart';
import '../../../../../../main.dart';
import '../repo.dart';
import '../responses/add_comment.dart';
import '../responses/add_reply.dart';
import '../responses/all_comments.dart';

enum DeenCommentApiTypes { getComments, addComment, addReply, likeComment, likeReply }

class ClipsCommentsCubit extends BaseCubit<DeenCommentApiTypes> {
  ClipsCommentsCubit() : super(DeenCommentApiTypes.getComments);
  final DeenClipsCommentsRepo _repo = DeenClipsCommentsImp();

  static ClipsCommentsCubit get([context]) => BlocProvider.of(context ?? navigatorKey.currentContext);

  // -------------------------- getComments --------------------------
  AllCommentsResponse? _commentsResponse;

  List<CommentResponseFromAll> get comments => _commentsResponse?.data ?? [];

  // Future getAllComments({required int clipId, int? specialCommentID, required PaginationMethod paginationMethod}) async {
  //   await fastPagination<AllCommentsResponse>(
  //     type: DeenCommentApiTypes.getComments,
  //     fun: (int page) => _repo.gatAllComments(clipId: clipId, specialCommentID: specialCommentID, page: page),
  //     onRefreshSuccess: (r) => _commentsResponse = r,
  //     onLoadMoreSuccess: (r) => _commentsResponse?.data?.addAll(r.data ?? []),
  //     toMeta: (r) => r.meta,
  //     paginationMethod: paginationMethod,
  //   );
  // }

  // -------------------------- add comment --------------------------
  // Future addComment({required ClipDetailsResponse clip, required String comment}) async {
  //   int clipId = clip.id ?? -1;
  //   if (clipId == -1) return;
  //
  //   CommentResponseFromAll tempComment =
  //       CommentResponseFromAll(content: comment, id: 0 - Random().nextInt(10000), localStatus: CommentStatus.loading);
  //   _updateCommentsAfterAddComment(tempComment);
  //   await fastFire<AddCommentResponse>(
  //     type: DeenCommentApiTypes.addComment,
  //     fun: () => _repo.addComment(clipId: clipId, comment: comment),
  //     onSuccess: (r) {
  //       StoryVideoCubit.get().add1ToClipCommentCount(clip);
  //       if (r.data != null) _replaceComments(oldComment: tempComment, newComment: r.data!);
  //     },
  //     onFailure: (l) {
  //       showToast(message: l.message,state: ToastStates.error );
  //       _removeCommentAfterAddCommentFailure(tempComment);
  //     },
  //   );
  // }

  void _replaceComments({required CommentResponseFromAll oldComment, required CommentResponseFromAll newComment}) {
    int? index = _commentsResponse?.data?.indexOf(oldComment);
    if (index == null || index == -1) return;
    _commentsResponse?.data?[index] = newComment;
    fire(DeenCommentApiTypes.getComments);
  }

  void _updateCommentsAfterAddComment(CommentResponseFromAll? comment) {
    if (comment == null) return;
    _commentsResponse?.data ??= [];
    _commentsResponse?.data?.add(comment);
    fire(DeenCommentApiTypes.getComments);
  }

  void _removeCommentAfterAddCommentFailure(CommentResponseFromAll? comment) {
    _commentsResponse?.data?.remove(comment);
    fire(DeenCommentApiTypes.getComments);
  }

 ///-------------------------- add reply --------------------------
//   Future addCommentReply({required ClipDetailsResponse clip, required String reply, required int commentId}) async {
//     int clipId = clip.id ?? -1;
//     if (clipId == -1) return;
//
//     CommentResponseFromAll tempComment = CommentResponseFromAll(
//       content: reply,
//       clipCommentId: commentId,
//       id: 0 - Random().nextInt(10000),
//       localStatus: CommentStatus.loading,
//     );
//     _updateCommentsAfterAddReply(tempComment);
//     await fastFire<AddReplyResponse>(
//       type: DeenCommentApiTypes.addReply,
//       fun: () => _repo.addReplyToComment(clipId: clipId, commentId: commentId.toString(), reply: reply),
//       onSuccess: (r) {
//         StoryVideoCubit.get().add1ToClipCommentCount(clip);
//         if (r.data != null) _replaceReplies(oldReply: tempComment, newReply: r.data!);
//       },
//       onFailure: (l) => _removeCommentAfterAddReplyFailure(tempComment),
//     );
//   }
//
//   void _replaceReplies({required CommentResponseFromAll oldReply, required CommentResponseFromAll newReply}) {
//     CommentResponseFromAll? comment = _commentsResponse?.data?.firstWhere((e) => e.id == oldReply.clipCommentId);
//     if (comment == null) return;
//     int? indexOfComment = _commentsResponse?.data?.indexOf(comment);
//     if (indexOfComment == null || indexOfComment == -1) return;
//
//     int? indexOfOldReply = _commentsResponse?.data?[indexOfComment].replies?.indexOf(oldReply);
//     if (indexOfOldReply == null || indexOfOldReply == -1) return;
//
//     _commentsResponse?.data?[indexOfComment].replies?[indexOfOldReply] = newReply;
//
//     fire(DeenCommentApiTypes.getComments);
//   }
//
//   void _updateCommentsAfterAddReply(CommentResponseFromAll? reply) {
//     if (reply == null || _commentsResponse?.data == null) return;
//     _commentsResponse!.data!.firstWhere((e) => e.id == reply.clipCommentId).replies?.add(reply);
//     fire(DeenCommentApiTypes.getComments);
//   }
//
//   void _removeCommentAfterAddReplyFailure(CommentResponseFromAll? comment) {
//     print("remove comment after add reply failure comment?.clipCommentId : ${comment?.clipCommentId} , ${comment?.id}");
//     _commentsResponse?.data?.firstWhere((e) => e.id == comment?.clipCommentId).replies?.remove(comment);
//     fire(DeenCommentApiTypes.getComments);
//   }
//
//   // -------------------------- like comment --------------------------
//   final Map<int, bool> _mapRunningAddLikeComment = {};
//
//   Future likeComment({required CommentResponseFromAll comment}) async {
//     int commentId = comment.id ?? -1;
//     bool like = comment.amILikedComment ?? false;
//     int oldCount = comment.likesCount ?? 0;
//
//     if (_mapRunningAddLikeComment[commentId] ?? false) return;
//     _mapRunningAddLikeComment[commentId] = true;
//
//     _addLikeToCommentBeforeCallApi(commentId: commentId, like: !like);
//     _addLikesCountOneComment(commentId: commentId, count: oldCount + (!like ? 1 : -1));
//
//     await fastFire<bool>(
//       type: DeenCommentApiTypes.likeComment,
//       fun: () => _repo.likeComment(commentId: commentId, key: 'comment_id'),
//       onSuccess: (v) {},
//       onFailure: (l) {
//         _addLikeToCommentBeforeCallApi(commentId: commentId, like: like);
//         _addLikesCountOneComment(commentId: commentId, count: oldCount);
//       },
//     );
//     _mapRunningAddLikeComment[commentId] = false;
//   }
//
//   void _addLikeToCommentBeforeCallApi({required int commentId, required bool like}) {
//     _commentsResponse?.data?.firstWhere((e) => e.id == commentId).amILikedComment = like;
//     fire(DeenCommentApiTypes.getComments);
//   }
//
//   void _addLikesCountOneComment({required int commentId, required int count}) {
//     _commentsResponse?.data?.firstWhere((e) => e.id == commentId).likesCount = count;
//     fire(DeenCommentApiTypes.getComments);
//   }
//
//   // -------------------------- like comment --------------------------
//   final Map<int, bool> _mapRunningAddLikeReply = {};
//
//   // Future likeReply({required int commentID,required int replyId, required bool like, required int oldCount}) async {
//   Future likeReply({required CommentResponseFromAll comment}) async {
//     int commentID = comment.clipCommentId ?? -1;
//     int replyId = comment.id ?? -1;
//     bool like = comment.amILikedComment ?? false;
//     int oldCount = comment.likesCount ?? 0;
//
//     print("_mapRunningAddLikeReply 1");
//     if (_mapRunningAddLikeReply[replyId] ?? false) return;
//     _mapRunningAddLikeReply[replyId] = true;
//     print("_mapRunningAddLikeReply 2");
//
//     _addLikeToReplyBeforeCallApi(commentId: commentID, replyId: replyId, like: !like);
//     _addLikesCountOneReply(commentId: commentID, replyId: replyId, count: oldCount + (!like ? 1 : -1));
//
//     await fastFire<bool>(
//       type: DeenCommentApiTypes.likeComment,
//       fun: () => _repo.likeComment(commentId: replyId, key: 'reply_id'),
//       onSuccess: (v) {},
//       onFailure: (l) {
//         _addLikeToReplyBeforeCallApi(commentId: commentID, replyId: replyId, like: like);
//         _addLikesCountOneReply(commentId: commentID, replyId: replyId, count: oldCount);
//       },
//     );
//     _mapRunningAddLikeReply[replyId] = false;
//   }
//
//   void _addLikeToReplyBeforeCallApi({required int commentId, required int replyId, required bool like}) {
//     _commentsResponse?.data?.firstWhere((e) => e.id == commentId).replies?.firstWhere((e) => e.id == replyId).amILikedComment = like;
//     fire(DeenCommentApiTypes.getComments);
//   }
//
//   void _addLikesCountOneReply({required int commentId, required int replyId, required int count}) {
//     _commentsResponse?.data?.firstWhere((e) => e.id == commentId).replies?.firstWhere((e) => e.id == replyId).likesCount = count;
//     fire(DeenCommentApiTypes.getComments);
//   }


}
