import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../app/utils/app_palette.dart';
import '../../../widgets/uti.dart';

class CommentTextField extends StatefulWidget {
  final Function(String)? onComment;
  final String hint;
  final bool paddingBottom;

  const CommentTextField({super.key, this.onComment, required this.hint, this.paddingBottom = true});

  @override
  State<CommentTextField> createState() => _CommentTextFieldState();
}

class _CommentTextFieldState extends State<CommentTextField> {
  final commentController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    return Padding(
      // padding: EdgeInsets.only(bottom:widget.paddingBottom? MediaQuery.of(context).viewInsets.bottom:0),
      padding: const EdgeInsets.only(bottom: 0),
      child: TextField(
        controller: commentController,
        onChanged: (_) {
          setState(() {});
        },
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: const TextStyle(color: Colors.grey),
          contentPadding: const EdgeInsets.all(10),
          border: const OutlineInputBorder(borderSide: BorderSide(width: 1, color: Color(0xffD4D4D4))),
          disabledBorder: const OutlineInputBorder(borderSide: BorderSide(width: 1, color: Color(0xffD4D4D4))),
          enabledBorder: const OutlineInputBorder(borderSide: BorderSide(width: 1, color: Color(0xffD4D4D4))),
          focusedBorder: const OutlineInputBorder(borderSide: BorderSide(width: 1, color: Color(0xffD4D4D4))),
          prefixIcon: SizedBox(
            width: 55,
            child: Row(
              children: [
                // const SizedBox(height: 10, width: 10, child: Center(child: CommentProfileAvatar(avatarRadios: 20))),
                const SizedBox(width: 10),
                UTI.defaultUserIcon(avatarRadios: 15),
              ],
            ),
          ),
          suffixIcon: InkWell(
              onTap: () {
                if (widget.onComment != null) {
                  String comment = commentController.text;
                  widget.onComment!(comment);
                  commentController.text = "";
                }
                // Navigator.pop(context);
              },
              // child: commentController.text.isEmpty ? null : const Icon(Icons.send, color: AppColors.colorPrimary)),
              child: Icon(Icons.send, color: commentController.text.isEmpty ? Colors.grey.shade300 : AppColor.primary)),
        ),
      ),
    );
  }
}
