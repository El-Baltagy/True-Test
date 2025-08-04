import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat/chat_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat_list/chat_list_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../../app/utils/images.dart';

class ChatList extends StatefulWidget {
  static ChatListViewModel model = ChatListViewModel(() => null);

  const ChatList({super.key});

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  ChatListViewModel get _model => ChatList.model;

  @override
  void initState() {
    ChatList.model = ChatListViewModel(_refresh);
    _model.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppBodyTemplateWidget(
      title: LocaleKeys.chat.tr(),
      child: _model.isBodyLoading ? loadingWidget() : listUsers(),
    );
  }

  Widget listUsers() {
    return _model.chats.isEmpty == true ?
     dataEmptyWidget(noData: LocaleKeys.noChatsAvailable.tr(), imageName: Images.chatEmptyImage, height: 250.h, width: 250.w) :
      ListView.builder(
        itemCount: _model.chats.length,
        itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: oneUser(_model.chats[i]),
            ));
  }

  Widget oneUser(UserChatInfo user) {
    UserChatInfoHead userToSend = UserChatInfoHead(
      expire: user.expire ,
      productName: user.productName ?? '',
      userImg: user.avatar,
      userName: user.name ?? '',
      productImage: user.productImage,
    );
    return InkWell(
      onTap: () => _model.onTapChat(user.productId ?? -1, user.userID ?? -1, userToSend),
      child: Container(
        height: 77,
        decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(10)), color: Colors.white, boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 1,
          )
        ]),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Row(
          children: [
            UTI.profileImage(user.productImage, radius: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(user.name ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(user.lastMsg ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: user.isRead == true ? Colors.grey : AppColor.primary,
                      fontWeight: user.isRead == true ? FontWeight.normal : FontWeight.w600,
                    )),
              ]),
            ),
            Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
              Text(user.time ?? '', style: const TextStyle(color: Colors.grey)),
              if ((user.msgCount ?? 0) != 0)
                CircleAvatar(
                    backgroundColor: AppColor.primary,
                    radius: 8.5,
                    child: Text(user.msgCount.toString(), style: const TextStyle(fontSize: 12, color: Colors.white))),
            ]),
          ],
        ),
      ),
    );
  }
}
