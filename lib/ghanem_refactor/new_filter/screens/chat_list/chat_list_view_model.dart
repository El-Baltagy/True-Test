import 'package:shop/app/services/base_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/chat/all_chat.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/chat.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat/chat.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat/chat_view_model.dart';
import 'package:shop/app/utils/components.dart';

class ChatListViewModel extends BaseViewModel {
  ChatListViewModel(super._reLoad);

  // ============= vars ==========
  final ChatRepo _repo = ChatImpl();

  List<ChatInfo>? _chats;

  // ============= init ==========
  void init() async {
    print("init");
    setBusy("body");
    (await _repo.getAllChat()).fold(
          (l) => l.showToast(),
          (r) => _chats = r.data,
    );
    setNotBusy("body");
  }

  // ============= data ==========
  List<UserChatInfo> get chats => ((_chats?.map((e) => e.toUserChatInfo())) ?? []).toList();

  bool get isBodyLoading => isLoading("body");

// ============= taps ==========
  void onTapChat(int productId, int toId,UserChatInfoHead user) =>
      navigateTo(context: context, widget: ChatScreen(productId: productId, toId: toId, userChatInfo: user)).then(
            (value) => init(),
      );

  void onReceiveMsg(MsgInfo msg){
    int? index = _chats?.indexWhere((e) => e.id == msg.msgId);
    if(index != null) {
      _chats?[index].isRead = 1;
      _chats?[index].message = msg.msg;

    }

  }
// ============= privet ==========
}

class UserChatInfo {
  String? name;
  String? avatar;
  String? time;
  String? lastMsg;
  bool? isRead;
  int? msgCount;
  int? productId;
  int? userID,expire;
  String? productName;
  String? productImage;

  UserChatInfo({this.name,required this.expire,this.productName, this.avatar, this.time, this.lastMsg, this.isRead, this.msgCount, this.productId, this.userID,this.productImage});
}
