import 'package:dio/dio.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/chat/constants/chat_constants.dart';
import 'package:gas_flutter/feature/chat/data/repo/chat_repo.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';

import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  static final String baseUrl = '';

  static final String _getAllConversation = "$baseUrl/chats/conversations";

  static final String getTotalConversation =
      "$baseUrl/chats/conversations?rowsPerPage=100";
  final String _getMessageUrl = "$baseUrl/chats/messages";

  final String sendConversation = "$baseUrl/chats/send-message";
  final String readConversation = "$baseUrl/chats/set-seen";
  final String deleteMessageUrl = "$baseUrl/chats/un-send-message";
  final String deleteConversationUrl =
      "$baseUrl/chats/conversations/${ChatConstants.conversationId}";

  final String searchMember = "$baseUrl/chats/search-members";
  final String _startConversation = "$baseUrl/chats/createConversation";
  final String _markAsSeen = "$baseUrl/chats/markAsSeen?conversation_id=";
  final String _sendMessage = "$baseUrl/chats/sendMessage";

  final String _createConversation = "$baseUrl/chats/createConversation";
  final String _chatMembers = "$baseUrl/chats/conversation-members";
  final String _leaveChat = "$baseUrl/chats/leave";
  final String _removeMember = "$baseUrl/chats/remove-member";
  final String _addMember = "$baseUrl/chats/add-member";


  Map cancelToken = {};

  void cancelTok(String url) {
    cancelToken.addAll({'url': url});
  }

  @override
  FutureDynamicFailure searchMembers({
    String? searchData,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: ((searchData ?? "").isNotEmpty)
          ? "$searchMember?search=$searchData"
          : searchMember,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure getAllConversation(
      {bool isFromRefresh = false, int page = 1}) async {
    String url = "$_getAllConversation?page=$page";

    // if (cancelToken['url'] != url || isFromRefresh) {
    //   final response = await NetworkFunctions.getRequest(
    //     url,
    //   );
    //   cancelTok(url);
    //   return decodeResponse(response).fold((l) => Left(l), (r) => Right(r));
    // } else {
    //   return null;
    // }

    return getIt<BaseApiRequest>().getResponse(
      endPoint: url,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure getAllMessage(
      {required String conversationId, int page = 1}) async {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _getMessageUrl,
      apiMethods: ApiMethods.get,
      queryParams: {
        'conversation_id': conversationId,
        'page': page,
      },
    );
  }

  @override
  FutureDynamicFailure readMessage({required String conversationId}) {
    throw UnimplementedError();
  }

  @override
  FutureDynamicFailure startConversation({required int receiverId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _startConversation,
      apiMethods: ApiMethods.post,
      body: {
        'receiver_id': receiverId,
      },
    );
  }

  @override
  FutureDynamicFailure markAsSeen({
    required String conversationId,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _markAsSeen + conversationId,
      apiMethods: ApiMethods.post,
    );
  }

  @override
  FutureDynamicFailure sendMessage({
    required String conversationId,
    required ConversationMessageModel messageModel,
  }) async {
    final formData = FormData.fromMap({
      'conversation_id': conversationId,
      'message': messageModel.message ?? '',
      if (messageModel.filePath != null)
        'file_path': await MultipartFile.fromFile(
          messageModel.filePath!,
          filename: messageModel.filePath!.split('/').last,
        ),
    });
    return getIt<BaseApiRequest>().getResponse(
        endPoint: _sendMessage, apiMethods: ApiMethods.post, body: formData);
  }

  // @override
  // Future<Either<ConversationMessageModel, FailureState>> startConversation(
  //     {required CreateConversationModel createConversationModel}) async {
  //   var map = createConversationModel.toJson(
  //     isSendImages: createConversationModel.image != null,
  //     isSendAudio: createConversationModel.audio != null,
  //     isFile: createConversationModel.file != null,
  //   );

  //   FormData _data = FormData.fromMap(map);

  //   // for attachments
  //   if (createConversationModel.image != null) {
  //     _data.files.add(
  //       MapEntry(
  //         'image',
  //         await MultipartFile.fromFile(
  //           createConversationModel.image!.path,
  //           filename: path.basename(createConversationModel.image!.path),
  //         ),
  //       ),
  //     );
  //   } else if (createConversationModel.audio != null) {
  //     // Uint8List bytes = await createConversationModel.audio!.readAsBytes();
  //     _data.files.add(
  //       MapEntry(
  //         'audio',
  //         await MultipartFile.fromFile(
  //           createConversationModel.audio!.path,
  //           filename: path.basename(
  //             createConversationModel.audio!.path,
  //           ),
  //           contentType: MediaType(
  //             "audio",
  //             path
  //                 .extension(path.basename(createConversationModel.audio!.path))
  //                 .replaceAll('.', ''),
  //           ),
  //         ),
  //       ),
  //     );
  //   } else if (createConversationModel.file != null) {
  //     _data.files.add(
  //       MapEntry(
  //         'file',
  //         await MultipartFile.fromFile(
  //           createConversationModel.file!.path,
  //           filename: path.basename(
  //             createConversationModel.file!.path,
  //           ),
  //           contentType: MediaType(
  //             "file",
  //             path
  //                 .extension(path.basename(createConversationModel.file!.path))
  //                 .replaceAll('.', ''),
  //           ),
  //         ),
  //       ),
  //     );
  //   }

  //   Dio dio = Dio();

  //   String uniqueId = '';
  //   //  await
  //     // SecureStorageServices()
  //     //   .readEncryptedValue(key: AppConstants.appUniqueId);

  //   var response = await dio.post(
  //     sendConversation,
  //     data: _data,
  //     options: Options(
  //       headers: {
  //         "Accept": "application/json",
  //         "Content-Type": "multipart/form-data",
  //         // AppConstants.appUniqueId: uniqueId,
  //       },
  //     ),
  //   );
  //   print(response);
  //   return
  //    decodingApi(response, fromJson: MessageSuccessModel.fromJson).fold(
  //     (l) {
  //       MessageSuccessModel model = l;
  //       ConversationMessageModel conversationMessageModel =
  //           model.conversationMessage!;
  //       return Left(conversationMessageModel);
  //     },
  //     (r) => Right(r),
  //   );
  // }

//   @override
//   FutureDynamicFailure readMessage({
//     required String conversationId,
//   }) async {
//     final response = await NetworkFunctions.postRequest(
//       {
//         'conversation_id': conversationId,
//       },
//       uri: readConversation,
//       showDialog: false,
//     );
//     return decodeResponse(response).fold((l) => Left(l), (r) => Right(r));
//   }

//   @override
//   FutureDynamicFailure deleteMsg({
//     required MsgDeleteUnsendModel msgModel,
//   }) async {
//     final response = await NetworkFunctions.postRequest(
//       msgModel.toJson(),
//       uri: deleteMessageUrl,
//       showDialog: false,
//     );
//     return decodeResponse(response).fold((l) => Left(l), (r) => Right(r));
//   }

// // delete for myself
//   @override
//   FutureDynamicFailure deleteMsgForMyself({
//     required MsgDeleteUnsendModel msgModel,
//   }) async {
//     final response = await NetworkFunctions.postRequest(
//       msgModel.toJson(),
//       uri: deleteMessageUrl,
//       showDialog: false,
//     );
//     return decodeResponse(response).fold((l) => Left(l), (r) => Right(r));
//   }

//   @override
//   FutureDynamicFailure deleteConversation({
//     required String conversationId,
//   }) async {
//     final response = await NetworkFunctions.deleteRequest(
//       deleteConversationUrl.replaceAll(
//           AppConstants.conversationId, conversationId),
//       showDialog: false,
//     );
//     return decodeResponse(response).fold((l) => Left(l), (r) => Right(r));
//   }

//   @override
//   FutureDynamicFailure getTotalConversations() async {
//     // final response = await NetworkFunctions.getRequest(getTotalConversation);

//     // return decodeResponse(response).fold((l) => Left(l), (r) => Right(r));

//     return locator<BaseApiRequest>().getResponse(
//       endPoint: getTotalConversation,
//       apiMethods: ApiMethods.get,
//     );
//   }

  @override
  FutureDynamicFailure createConversation({required receiverId}) {
    String? grpName;
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _createConversation,
      apiMethods: ApiMethods.post,
      body: {
        'receiver_id': receiverId,
        'name': grpName ?? '',
      },
    );
  }
}
