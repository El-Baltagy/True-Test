import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shop/app/services/base_view_model.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/chat/one_chat.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/chat.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat/widget/menu_language_translation.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import 'package:shop/app/utils/components.dart';

class ChatViewModel extends BaseViewModel {
  final int toId;
  final int productId;

  ChatViewModel(super._reLoad, {this.userChatInfo, required this.toId, required this.productId});

  // ============= vars ==========
  final ChatRepo _repo = ChatImpl();
  List<MsgInfo>? _chatStack;
  final UserChatInfoHead? userChatInfo;
  List<int> _selectedIds = [];


  // ============= init ==========
  void init({bodyText = "body"}) async {
    setBusy(bodyText);
    (await _repo.getOneChat(toId: toId, productId: productId)).fold((l) => l.showToast(), (r) {
      _chatStack = r.data == null ? [] : r.data!.map((e) => e.toMsgInfo()).toList().reversed.toList();
      if (r.data?.isEmpty ?? true) return;
      // productName = r.data!.first.product?.name ?? '';
      // userName = r.data!.first.members?.member1.getFullName() ?? '';
      // userImg = r.data!.first.members?.member1?.getProfileImage();
    });
    setNotBusy(bodyText);
    // Future.delayed(const Duration(milliseconds: 200)).then((value) => autoScrollDown());
  }

  // ============= data ==========
  TextEditingController  msgController    = TextEditingController();
  final ScrollController controllerScroll = ScrollController();

  bool get isBodyLoading => isLoading("body");

  List<MsgInfo> get chatStack => _chatStack ?? [];

  bool get showDeleteOption => _selectedIds.isNotEmpty;

  bool isSelectedMsg(int? id) => _selectedIds.contains(id);

// ============= taps ==========
  void onTapDeleteMessages(){
      print("onTapDeleteMessages"); // todo implement
  }

  void onTapMessage(int? id) {
    if (_selectedIds.isEmpty || id == null) return;
    _addSelectedId(id);
  }

  void onLongPressMessage(int? id) {
    if (id == null) return;
    _addSelectedId(id);
  }

  void onTapBck(context) {
    if (_selectedIds.isNotEmpty) {
      _selectedIds.clear();
      reLoad();
    } else {
      Navigator.of(context).pop();
    }
  }


  void onTapProduct() => navigateTo(widget: ProductDetailsScreenV2(productId: productId.toString()));

  void onSendMsg() async {
    if (_chatStack == null) return;

    String msg = msgController.text;
    if (msg.isEmpty) return;
    if(msg.startsWith(' ') && msg.isEmpty) return;
    msgController.clear();
    String time = DateTime.now().toString().split(" ").last.split(".").first;
    int id = 1 - Random().nextInt(1000000);
    _chatStack!.insert(0 , MsgInfo(isMe: true, msg: msg, state: MsgState.pending, time: time,msgId: id));
    reLoad();
    // Future.delayed(const Duration(milliseconds: 100)).then((value) => autoScrollDown()); // wait for build to complete
    int index = _chatStack!.indexWhere((e) => e.msgId == id);
    (await _repo.sendMsg(msg: msg, toId: toId, productId: productId)).fold(
      (l) {
        l.showToast();
        _chatStack![index].state = MsgState.error;
      },
      (r) {
        if (r.data != null) _chatStack![index] = r.data!.first.toMsgInfo();
        if (r.data != null) init(bodyText: "updateService");
        // r.data?.add(OneChatMsg(id: id,createAt: time,))
      },
    );
    reLoad();
  }

  void onTapTranslationDialog({required void Function(String)? onChangedLanguage}){
    print('details details details ssss ');
    showDialog<void>(
      context: context, builder: (context) => MenuLanguageTranslation(
      // isLoadingLanguage: isLoadingTranslation,
      onChangedLanguage: onChangedLanguage,
    ),);
  }

  // bool isLoadingTranslation = false;

  String? languageTextApi;
  void onTranslationText({required String languageText,required String languageCode,
    required void Function(String)? onChangedText}) async {
    // isLoadingTranslation = true;
    // Future.delayed(const Duration(milliseconds: 100)).then((value) => autoScrollDown());
    // wait for build to complete
    (await _repo.translationTextChat(languageText: languageText,languageCode: languageCode)).fold(
          (l) {
            // isLoadingTranslation = false;
        l.showToast();
      },
          (r) {
            // isLoadingTranslation = false;
            // ToastManager.success(r.message);
            // Navigator.pop(context);
            onChangedText!(r.data ?? "");
            print('languageText languageText ${r.data}');
            print('languageText languageText $languageTextApi');
            },
    );
    reLoad();
  }


  void recieveMsg(MsgInfo msg) {
    print("recieveMsg");
    if (_chatStack == null || _chatStack!.isEmpty) return;
    print("recieveMsg 0");

    if (toId != msg.senderID) return;
    print("recieveMsg ok");

    _chatStack!.add(msg);
    autoScrollDown();
    reLoad();
    // Future.delayed(const Duration(milliseconds: 100)).then((value) => autoScrollDown());
  }

// ============= privet ==========
  void _addSelectedId(int id) {
    return; // todo remove this to activate delete messages
    if (_selectedIds.contains(id)) {
      _selectedIds.remove(id);
    } else if (!_selectedIds.contains(id)) {
      _selectedIds.add(id);
    }
    reLoad();
  }

  void autoScrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controllerScroll.animateTo(
        controllerScroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

  }
}

enum MsgState { done, pending, error, received }

class MsgInfo {
  bool isShow = true;
  int? msgId;
  int? senderID;
  String? msg;
  String? msgTranslation;
  bool isMe;
  String? time;
  MsgState? state;

  MsgInfo({this.senderID, this.msgId,this.msgTranslation, this.msg, required this.isMe, this.time, this.state});
}

extension MsgStateEx on MsgState? {
  Widget toWidget() => switch (this) {
        null => const Text("⚠️"),
        MsgState.done => const Text("✔✔", style: TextStyle(fontSize: 10, color: Colors.grey)),
        MsgState.pending => const Text("🕟"),
        MsgState.error => const Text("⚠️"),
        MsgState.received => const Text("✔✔", style: TextStyle(fontSize: 10, color: Colors.lightBlueAccent)),
      };
}

class UserChatInfoHead {
  String? userImg;
  String userName;
  String productName;
  String? productImage ;
  int?   expire;

  UserChatInfoHead({this.userImg, this.userName = "", this.productName = "",required this.expire , required this.productImage});
}
