import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';

import '../../../../../app/shared/base_cubit/bse_cubit.dart';
import '../../../../../app/shared/model/base_pagination_response.dart';
import '../../../../../main.dart';
import '../data/cubit/clips_comments_cubit.dart';
import '../data/responses/all_comments.dart';

class CommentsViewModel {
  final AllStoryVideoResponseModel _storyVideo;

  final int? _initComment;
  final Function() _refresh;
  final Function()? onTapLogin;

  CommentsViewModel(this._refresh, this._storyVideo, this._initComment, this.onTapLogin);

  // ============= vars ==========
  final ClipsCommentsCubit _cubit = ClipsCommentsCubit.get();

  // ============= init ==========
  void init() async {
    if (_storyVideo.id == null) return;
    // _cubit.getAllComments(clipId: _clip.id ?? -1, paginationMethod: PaginationMethod.refresh);
  }

  // ============= data ==========
  bool isLoadingMoreDataNow = false;

  List<CommentResponseFromAll> get comments => _cubit.comments;

  BasePaginationResponse get _commentsPagination => _cubit.paginationOf(DeenCommentApiTypes.getComments);

  bool get isNoMorePagination => _commentsPagination.lastPage <= _commentsPagination.currentPage;

  // ============= taps ==========
  void onTapShowMoreComments() {
    if (_storyVideo.id == null) return;
    // _cubit.getAllComments(clipId: _clip.id ?? -1, specialCommentID: _initComment, paginationMethod: PaginationMethod.loadMore);
  }

  void onTapSendComment(String comment) async {
    if (await _checkIfNotLoginAndShowDialogLoggingFirst()) return;
    if (comment.isEmpty) return;
    // _cubit.addComment(clip: _clip, comment: comment);
  }

  void onTapSendReply(int commentId, String comment) async {
    if (await _checkIfNotLoginAndShowDialogLoggingFirst()) return;
    // _cubit.addCommentReply(clip: _clip, commentId: commentId, reply: comment);
  }

  void onTapLike(CommentResponseFromAll comment) async {
    if (await _checkIfNotLoginAndShowDialogLoggingFirst()) return;
    if (comment.id == null) return;

    print(comment.toJson());
    if (comment.isReply()) {
      // _cubit.likeReply(comment: comment);
    } else {
      // _cubit.likeComment(comment: comment);
    }
  }

// ============= privet ==========
  Future<bool> _checkIfNotLoginAndShowDialogLoggingFirst() async {
    if (loginResponse.isNotHaveToken) {
      print("AppLocalStorage.token == null $onTapLogin");
      showDialogUMustLoginIfNotLogin();
      return true;
    }
    return false;
  }
}
