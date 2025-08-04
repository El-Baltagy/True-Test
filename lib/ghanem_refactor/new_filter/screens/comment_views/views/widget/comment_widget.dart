import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../app/shared/widget/custom_image_network.dart';
import '../../../../../../app/utils/app_palette.dart';
import '../../../../../../translations/locale_keys.g.dart';
import '../../../widgets/uti.dart';
import '../../data/responses/all_comments.dart';
import 'comment_text_field.dart';

class CommentWidget extends StatefulWidget {
  final CommentResponseFromAll comment;
  final Function(int commentId, String reply)? onTapReply;
  final Function(CommentResponseFromAll comment) onLikedComment;

  const CommentWidget({super.key, required this.comment, this.onTapReply, required this.onLikedComment});

  @override
  State<CommentWidget> createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<CommentWidget> {
  double get avatarRadios => 20;

  // double get baseAvatarWidth => avatarRadios * 2 + 10;
  double get baseAvatarWidth => 0;

  double get baseLikeWidth => 0;

  bool showReply = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: (){},
          // onTap: () => navigateTo(context, UserProfileClips(userId: widget.comment.userId)),
          child: buildUserIcon(),
        ),
        const SizedBox(width: 10),
        Expanded(
            child: Column(children: [
          GestureDetector(
              onTap: (){},
              // onTap: () => navigateTo(context, UserProfileClips(userId: widget.comment.userId)),
              child: buildNameAndDate()),
          const SizedBox(height: 5),
          buildAvatarAndComment(),
          const SizedBox(height: 5),
          if (!widget.comment.isReply()) buildTextReply(),
          if (!widget.comment.isReply() && showReply) ...[const SizedBox(height: 10), buildReplyTextField()],
          if (widget.comment.replies?.isNotEmpty ?? false) ...[const SizedBox(height: 10), buildReplies()],
          // if (!widget.comment.isReply() && showReply) ...[const SizedBox(height: 10),buildReplyTextField()]
        ])),
        // const SizedBox(width: 10),
        // const SizedBox(height: 50),
        buildLikeComment(),
      ],
    );
  }

  Widget buildUserIcon() {
    return CachedImageWidget(
      imageUrl: widget.comment.getImage(),
      height: avatarRadios * 2,
      width: avatarRadios * 2,
      errorWidget: UTI.defaultUserIcon(avatarRadios: avatarRadios),
      // borderRadius: BorderRadius.circular(avatarRadios),
      isCircle: true,
    );
  }

  Row buildLikeComment() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Column(children: [
          GestureDetector(
            onTap: () => widget.onLikedComment(widget.comment),
            child: Icon(
              widget.comment.amILikedComment ?? false ? Icons.favorite : Icons.favorite_border,
              color: widget.comment.amILikedComment ?? false ? AppColor.primary : Colors.grey,
              size: 20,
            ),
          ),
          Text((widget.comment.likesCount ?? 0).toString()),
        ]),
      ],
    );
  }

  // -------------------------- replies --------------------------
  Widget buildReplies() {
    if (widget.comment.replies?.isEmpty ?? true) return const SizedBox();
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.comment.replies!.length,
      itemBuilder: (_, i) => buildOneReply(widget.comment.replies![i]),
      separatorBuilder: (_, __) => const SizedBox(height: 10),
    );
  }

  Row buildOneReply(CommentResponseFromAll reply) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: baseAvatarWidth),
        Expanded(child: CommentWidget(comment: reply, onLikedComment: widget.onLikedComment)),
        SizedBox(width: baseLikeWidth),
      ],
    );
  }

  // -------------------------- avatar and comment --------------------------
  Row buildAvatarAndComment() {
    Color commentColor = widget.comment.localStatus == CommentStatus.done ? Colors.black : Colors.grey;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: baseAvatarWidth),
        Expanded(child: Text(widget.comment.content ?? '', style: TextStyle(fontSize: 12, color: commentColor))),
        // Expanded(child: Text(randomText(), style: const TextStyle(fontSize: 12))),
        SizedBox(width: baseLikeWidth),
      ],
    );
  }

  // -------------------------- button show text field to reply --------------------------
  Widget buildTextReply() {
    return GestureDetector(
      onTap: () {
        showReply = !showReply;
        setState(() {});
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: baseAvatarWidth),
          const Expanded(child: Text("Reply", style: TextStyle(fontSize: 12, color: Color(0xff8F8F8F)))),
          SizedBox(width: baseLikeWidth),
        ],
      ),
    );
  }

  // -------------------------- the text field of reply --------------------------
  Widget buildReplyTextField() {
    return SizedBox(
      height: 40,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: baseAvatarWidth),
          Expanded(child: CommentTextField(onComment: callOnTapReply, hint: LocaleKeys.addReply.tr())),
          SizedBox(width: baseLikeWidth),
        ],
      ),
    );
  }

  callOnTapReply(String comment) {
    if (widget.onTapReply == null) return;
    if (comment.isEmpty) return;
    return widget.onTapReply!(widget.comment.id ?? -1, comment);
  }

  // -------------------------- name and date (header of comment) --------------------------
  Row buildNameAndDate() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: baseAvatarWidth),
        // Expanded(child: Text(widget.comment.getUserName(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500))),
        // Text(widget.comment.createdAt ?? '', style: const TextStyle(fontSize: 12, color: Color(0xff6A6A6A))),
        Expanded(
            child: Text.rich(
          TextSpan(
            text: widget.comment.getUserName(),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            children: [
              TextSpan(text: "  ${widget.comment.createdAt ?? ''}", style: const TextStyle(fontSize: 12, color: Color(0xff6A6A6A))),
            ],
          ),
        )),
        SizedBox(width: baseLikeWidth),
      ],
    );
  }
}
