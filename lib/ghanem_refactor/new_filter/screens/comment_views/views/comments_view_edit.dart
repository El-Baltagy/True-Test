import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/comment_views/views/widget/comment_text_field.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/comment_views/views/widget/comment_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';

import '../../../../../app/shared/base_cubit/block_builder_widget.dart';
import '../../../../../app/utils/app_palette.dart';
import '../../../../../main.dart';
import '../../../../../translations/locale_keys.g.dart';
import '../../../widgets/shimmer.dart';
import '../data/cubit/clips_comments_cubit.dart';
import 'comments_view_model.dart';


Future openComments({required AllStoryVideoResponseModel clip,int? initComment, Function()? onTapLogin,
  required dynamic Function() initService,required DeenCommentApiTypes deenCommentApiTypes}) async {
  await showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(topLeft: Radius.circular(25.0), topRight: Radius.circular(25.0)),
    ),
    isScrollControlled: true,
    context: navigatorKey.currentContext!,
    builder: (_) => CommentsView(clip: clip,initComment: initComment,
      initService: initService,
      onTapLogin: onTapLogin,deenCommentApiTypes: deenCommentApiTypes,),
    // builder: (_) => TestWidget(),
  );
}

class CommentsView extends StatefulWidget {
  final int? initComment;
  final AllStoryVideoResponseModel clip;
  final DeenCommentApiTypes deenCommentApiTypes;
  final Function()? onTapLogin;
  final Function() initService;
  const CommentsView({super.key,required this.initService,required this.deenCommentApiTypes,
    required this.clip,this.initComment, this.onTapLogin});

  @override
  State<CommentsView> createState() => _CommentsViewState();
}

class _CommentsViewState extends State<CommentsView> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final CommentsViewModel _model = CommentsViewModel(_refresh, widget.clip,widget.initComment,widget.onTapLogin);

  @override
  void initState() {
    // _model.init();
    /// todo: this service calls the api by screens
    widget.initService();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return buildBody();
  }

  Widget buildBody() {
    return Padding(
      padding: EdgeInsets.only(bottom: true ? MediaQuery.of(context).viewInsets.bottom : 0),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * .7,
        child: Column(
          children: [
            const SizedBox(height: 8),
            smallLine(),
            const SizedBox(height: 8),
            Text(LocaleKeys.comments.tr(), style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            bigLine(),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    buildCommentsBuilder(),
                    const SizedBox(height: 10),
                    buildButtonShowMore(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            CommentTextField(onComment: _model.onTapSendComment, hint: LocaleKeys.addComment.tr()),
          ],
        ),
      ),
    );
  }

  // -------------------------- comments shimmer --------------------------
  Widget buildCommentsShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: 10,
        itemBuilder: (_, i) => SizedBox(
          height: 50,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(borderRadius: BorderRadius.circular(50), child: ShimmerHelper.buildBasicShimmer2(height: 35, width: 35)),
              const SizedBox(width: 5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerHelper.buildBasicShimmer2(height: 15),
                    const SizedBox(height: 10),
                    ShimmerHelper.buildBasicShimmer2(height: 15, width: Random().nextInt(150) + 50)
                  ],
                ),
              ),
            ],
          ),
        ),
        separatorBuilder: (_, __) => const SizedBox(height: 10),
      ),
    );
  }

  // -------------------------- comments --------------------------
  BlockBuilderWidget<ClipsCommentsCubit, DeenCommentApiTypes> buildCommentsBuilder() {
    return BlockBuilderWidget<ClipsCommentsCubit, DeenCommentApiTypes>(
      types:   [widget.deenCommentApiTypes],
      loading: (_) => buildCommentsShimmer(),
      body: (_) => buildComments(),
    );
  }

  Widget buildComments() {
    var comments = ClipsCommentsCubit.get().comments;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: comments.isEmpty? emptyComment(): ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: comments.length,
        itemBuilder: (_, i) => CommentWidget(comment: comments[i], onTapReply: _model.onTapSendReply, onLikedComment: _model.onTapLike),
        // itemBuilder: (_, i) => CommentItem(comment: comments[i]),
        separatorBuilder: (_, __) => const SizedBox(height: 10),
      ),
    );
  }

  // -------------------------- button to show more --------------------------
  Widget buildButtonShowMore() {
    return BlockBuilderWidget<ClipsCommentsCubit, DeenCommentApiTypes>(
      types:   [widget.deenCommentApiTypes],
      fetchMore: (_) => buildCommentsShimmer(),
      body: (_) {
        if (_model.isNoMorePagination) return const SizedBox();
        return GestureDetector(
          onTap: _model.onTapShowMoreComments,
          child: buildShowMoreButton(AppColor.primary),
        );
      },
    );
  }

  Text buildShowMoreButton(Color clr) => Text("show more", style: TextStyle(color: clr, fontWeight: FontWeight.w500));

  // -------------------------- lines --------------------------
  Container bigLine() {
    return Container(
      height: 1,
      width: double.infinity,
      color: const Color(0xffeeeeee),
    );
  }

  Container smallLine() => Container(height: 4, width: 40, decoration: BoxDecoration(color: const Color(0xff707070), borderRadius: BorderRadius.circular(3)));

  Column emptyComment(){return Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [SizedBox(height: 50.h),
        const Icon(Icons.comment,size: 40,color: AppColor.colorAppTime),
        const SizedBox(height: 20),
        Text(LocaleKeys.noCommentsYet.tr(),style: const TextStyle(fontSize: 16,color: Colors.black))
      ]);}
}
