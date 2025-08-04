import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat/chat_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

class ChatScreen extends StatefulWidget {
  static ChatViewModel model = ChatViewModel(() => null, toId: -1, productId: -1, userChatInfo: null);

  final int toId;
  final int productId;
  final UserChatInfoHead userChatInfo;

  const ChatScreen({super.key, required this.toId, required this.productId, required this.userChatInfo});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  final RefreshController _refreshController =
  RefreshController(initialRefresh: false);

  TapDownDetails details = TapDownDetails();

  ChatViewModel get _model => ChatScreen.model;

  @override
  void initState() {
    ChatScreen.model = ChatViewModel(_refresh, toId: widget.toId, productId: widget.productId, userChatInfo: widget.userChatInfo);
    _model.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (v) async {
        if (v) return;
        _model.onTapBck(context);
      },
      child: Scaffold(
        body: _model.isBodyLoading ? loadingWidget() : body(),
      ),
    );
  }

  Container body() {
    return Container(
      margin: EdgeInsets.only(top: 35.h),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/chat_bg.png"),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.white10, BlendMode.difference),
        ),
      ),
      child: Column(
        children: [
          userInfo(),
          productName(),
          chatContainer(),
          sendButton(),
        ],
      ),
    );
  }

  Widget userInfo({double paddingLeft = 50}) => Container(
        color: Colors.white,
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            InkWell(onTap: () => _model.onTapBck(context), child: SizedBox(width: paddingLeft, child: const Icon(Icons.arrow_back_ios))),
            UTI.profileImage(_model.userChatInfo?.userImg, radius: 20),
            const SizedBox(width: 10),
            Expanded(child: Text(_model.userChatInfo?.userName ?? "", maxLines: 1, overflow: TextOverflow.ellipsis)),
            _model.showDeleteOption
                ? InkWell(
                    onTap: _model.onTapDeleteMessages,
                    child: const Padding(padding: EdgeInsets.all(8.0), child: Icon(Icons.delete_outline, color: AppColor.primary)))
                : InkWell(
                    onTap: _model.onTapProduct,
                    child: UTI.profileImage(_model.userChatInfo?.productImage, radius: 20),
                  ),
            const SizedBox(width: 15),
          ],
        ),
      );

  Widget productName({double paddingLeft = 50})  {
    if (_model.userChatInfo?.expire ==1) {
      return SizedBox();
    }
    return InkWell(
      onTap: _model.onTapProduct,
      child: Container(
        decoration: BoxDecoration(color: Colors.white, border: Border.all(color: const Color(0xffE2E2E2))),
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            SizedBox(width: paddingLeft + 5),
            Text("${LocaleKeys.nameOfProduct.tr()} : "),
            Text(
              _model.userChatInfo?.productName ?? "",
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Widget chatContainer() => Expanded(
          child: SizedBox(
              // width: double.infinity,
              // color: Colors.grey,
              child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SmartRefresher(
          controller: _refreshController,
          enablePullDown: false,
          enablePullUp: false,
          reverse: true,
          child: ListView.builder(
            reverse: true,
            shrinkWrap: true,
            controller: _model.controllerScroll,
            itemCount: _model.chatStack.length,
            itemBuilder: (_, i) => oneChatMsg(_model.chatStack[i]),
          ),
        ),
      )));

  Widget sendButton() => Container(
      decoration:
          const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5))),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: TextFormField(
        controller: _model.msgController,
        onChanged: (value) {
          if (_model.msgController.text.trim().isEmpty) {
            _model.msgController.text=value.trim();
          }

        },
        /// todo: add this because when on tap on screen close the Keyboard
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        keyboardType: TextInputType.multiline,
        decoration: InputDecoration(
            label: Text(LocaleKeys.TypeMessage.tr()),
            focusedBorder:
                OutlineInputBorder(borderSide: const BorderSide(color: Colors.transparent, width: 0), borderRadius: BorderRadius.circular(25.0)),
            enabledBorder:
                OutlineInputBorder(borderSide: const BorderSide(color: Colors.transparent, width: 0), borderRadius: BorderRadius.circular(25.0)),
            errorBorder:
                OutlineInputBorder(borderSide: const BorderSide(color: Colors.transparent, width: 0), borderRadius: BorderRadius.circular(25.0)),
            suffixIcon: Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                  onTap: _model.onSendMsg,
                  child: const CircleAvatar(radius: 15, backgroundColor: Colors.white, child: Icon(Icons.send, color: AppColor.primary))),
            )),
      ));

  Widget oneChatMsg(MsgInfo info) {
    Radius r5 = const Radius.circular(5);
    Radius r0 = const Radius.circular(0);
    return InkWell(
      onTap: () => _model.onTapMessage(info.msgId),
      onLongPress: () => _model.onLongPressMessage(info.msgId),
      child: Container(
        color: _model.isSelectedMsg(info.msgId) ? Colors.blue.withOpacity(.2) : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: info.isMe ? MainAxisAlignment.start : MainAxisAlignment.end,
                children: [
                  if(!info.isMe)...[
                    translateTextChatWidget(info)
                  ],
                  Container(
                      width: context.width * .7,
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      decoration: BoxDecoration(
                        color: info.isMe ? AppColor.primary : Colors.grey.shade300,
                        borderRadius:
                            BorderRadius.only(topRight: !info.isMe ? r5 : r0, topLeft: !info.isMe ? r0 : r5, bottomLeft: r5, bottomRight: r5),
                      ),
                      child: Text(info.msgTranslation ?? info.msg ?? "")),
                  SizedBox(
                    width: 5.w,
                  ),
                  if(info.isMe)...[
                    translateTextChatWidget(info)
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: info.isMe ? MainAxisAlignment.start : MainAxisAlignment.end,
                children: [
                  Text("${info.time}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(width: 5),
                  if(info.isMe) info.state.toWidget(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  GestureDetector translateTextChatWidget(MsgInfo info) {
    return GestureDetector(
      onTap: () {
        print('details details details');
        _model.onTapTranslationDialog(
          onChangedLanguage: (languageCode) {
            Navigator.pop(context);
            // AuthCubit.get(context).loginFunction(context, phoneNumber: '_phoneController.text', password: '_passwordController.text');
            _model.onTranslationText(
              languageText: info.msg ?? "",
              languageCode: languageCode,
              onChangedText: (languageTextApi) {
                info.msgTranslation = languageTextApi;
                print('info.msgTranslation ${info.msgTranslation}');
                setState(() {});
              },
            );
          },
        );
        setState(() {});
        print('details details details');
      },
      child: Container(
        width: 35.w,
        height: 35.h,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          Icons.translate,
          size: 20.r,
          color: AppColor.primary,
        ),
      ),
    );
  }

// void onTapImage(String? img) {
//   if (img?.isEmpty ?? true) return;
//   showDialog(
//     context: context,
//     builder: (_) => Dialog(child: UTI.cachedImage(img)),
//   );
// }
}
