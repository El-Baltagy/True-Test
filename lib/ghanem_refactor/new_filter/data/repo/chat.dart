import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/chat/all_chat.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/chat/one_chat.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/chat/send_msg.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/defualt_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class ChatRepo {
  Future<Either<Failure, SendMsgResponse>> sendMsg({required String msg, required int toId, required int productId});

  Future<Either<Failure, OneChatResponse>> getOneChat({required int toId, required int productId});

  Future<Either<Failure, DefaultResponse>> translationTextChat({required String languageText, required String languageCode});

  Future<Either<Failure, AllChatResponse>> getAllChat();

// Future<Either<Failure, >> deleteMsg(int id);
}

class ChatImpl implements ChatRepo {
  @override
  Future<Either<Failure, AllChatResponse>> getAllChat() async {
    return await handleResponse(
      endPoint: ApiConstantsV2.getAllChats,
      asObject: (e) => AllChatResponse.fromJson(e),
      method: DioMethod.post,
    );
  }

  @override
  Future<Either<Failure, OneChatResponse>> getOneChat({required int toId, required int productId}) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.oneChat,
      asObject: (e) => OneChatResponse.fromJson(e),
      method: DioMethod.post,
      data: {"to": toId, "product_id": productId},
    );
  }

  @override
  Future<Either<Failure, SendMsgResponse>> sendMsg({required String msg, required int toId, required int productId}) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.sendMsgChat,
      asObject: (e) => SendMsgResponse.fromJson(e),
      method: DioMethod.post,
      data: {"to": toId, "product_id": productId, "message": msg},
    );
  }

  @override
  Future<Either<Failure, DefaultResponse>> translationTextChat({required String languageText, required String languageCode}) async {
    // TODO: implement translationTextChat
    return await handleResponse(
      endPoint: ApiConstantsV2.translateTextChat,
      asObject: (e) => DefaultResponse.fromJson(e),
      method: DioMethod.post,
      data: {"text": languageText, "target_lang": languageCode},
    );
  }
}
