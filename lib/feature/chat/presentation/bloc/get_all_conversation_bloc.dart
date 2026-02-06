import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:injectable/injectable.dart';

import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/chat/data/repo/chat_repo.dart';
import 'package:gas_flutter/feature/chat/domain/dao/chat_search_item_model.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_state.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:uuid/uuid.dart';

@lazySingleton
class GetAllConversationBloc
    extends BaseBloc<GetAllConversationEvent, GetAllConversationState> {
  GetAllConversationBloc() : super(GetAllConversationInitial()) {
    on<FetchGetAllConversationEvent>(_fetchAllConversation);
    on<AddConversationToListEvent>(_addConversationToList);
    on<ClearConversationState>(_clearConversationState);

    /// search chat
    on<ChatSearchEvent>(_searchChatMember);
    on<StartConversationEvent>(_startConversation);
    on<ResetStartConversationStatusEvent>(_resetStartConvoStatus);
    on<FetchMessageByIdEvent>(_getConvoById);
    on<MarkAsSeenEvent>(_markAsSeen);

    /// messaging
    on<SendMessageEvent>(_sendMessage);
    on<UpdateMessageFromSocketEvent>(_updateMsgFromSocket);
    on<UpdateMessageListFromSocketEvent>(_updateMsgListFromSocket);
  }

  // ----------------------------------------------------------------------
  // ⚡ FIXED: No duplicate message when socket returns the same message
  // ----------------------------------------------------------------------

  void _sendMessage(
      SendMessageEvent event, Emitter<GetAllConversationState> emit) async {
    final String localId = const Uuid().v4();

    final ConversationMessageModel localMsg =
        event.messageModel.copyWith(localUuid: localId, isLocalmsg: true);

    final updatedMap =
        Map<int, AbsPaginationState<List<ConversationMessageModel>>>.from(
            state.converSationMap);

    final currentMessages = List<ConversationMessageModel>.from(
      updatedMap[event.convoId]?.data ?? [],
    );

    currentMessages.insert(0, localMsg);
    updatedMap[event.convoId] =
        (updatedMap[event.convoId] ?? AbsPaginationState(data: []))
            .copyWith(data: currentMessages);

    emit(state.copyWith(converSationMap: updatedMap));

    /// API call in background; socket will update later
    DynamicFailure _respo = await getIt<ChatRepository>().sendMessage(
      messageModel: event.messageModel,
      conversationId: event.convoId.toString(),
    );

    _respo.fold((l) {}, (r) {
      showToast(message: 'Failed to send message', type: ToastEnum.error);
      log('Failed to send message');
    });
  }

  void _updateMsgFromSocket(UpdateMessageFromSocketEvent event,
      Emitter<GetAllConversationState> emit) async {
    Map<int, AbsPaginationState<List<ConversationMessageModel>>> stateData =
        state.converSationMap;

    List<ConversationMessageModel> convoData =
        stateData[event.convoId]?.data ?? [];

    int indexToReplace = convoData.indexWhere((msg) =>
        msg.localUuid != null &&
        msg.senderId == event.messageModel.senderId &&
        msg.message == event.messageModel.message);

    if (indexToReplace > -1) {
      convoData[indexToReplace] =
          event.messageModel.copyWith(localUuid: null, isLocalmsg: false);
    } else {
      convoData.insert(0, event.messageModel.copyWith(isLocalmsg: false));
    }

    stateData[event.convoId] =
        stateData[event.convoId]!.copyWith(data: convoData);

    emit(state.copyWith(converSationMap: {}));
    emit(state.copyWith(converSationMap: stateData));
  }

  // ----------------------------------------------------------------------
  // ℹ️ Existing unchanged functions below
  // ----------------------------------------------------------------------

  void _updateMsgListFromSocket(UpdateMessageListFromSocketEvent event,
      Emitter<GetAllConversationState> emit) async {
    List<ChatHomeConversationItemModel> stateData = state.allConversationList;

    for (ChatHomeConversationItemModel newItem in event.msgList) {
      final int index = stateData
          .indexWhere((item) => item.lastMessage?.conversationId == newItem.id);

      if (index > -1) {
        LastMessage _lastMessage =
            stateData[index].lastMessage ?? LastMessage();
        _lastMessage = _lastMessage.copyWith(
          message: newItem.lastMessage?.message,
          status: newItem.lastMessage?.status,
          updatedAt: newItem.lastMessage?.updatedAt,
        );
        stateData[index] = stateData[index].copyWith(
          lastMessage: _lastMessage,
          unreadCount: newItem.unreadCount,
        );
      }
    }
    emit(state.copyWith(allConversationList: []));
    emit(state.copyWith(allConversationList: stateData));
  }

  void _markAsSeen(
      MarkAsSeenEvent event, Emitter<GetAllConversationState> emit) async {
    await getIt<ChatRepository>().markAsSeen(
      conversationId: event.convoId.toString(),
    );
  }

  void _getConvoById(FetchMessageByIdEvent event,
      Emitter<GetAllConversationState> emit) async {
    Map<int, AbsPaginationState<List<ConversationMessageModel>>> stateMap =
        state.converSationMap;
    if (!stateMap.containsKey(event.convoId) || event.isToRefresh) {
      stateMap[event.convoId] =
          AbsPaginationState<List<ConversationMessageModel>>(
              absNormalStatus: AbsNormalStatus.loading,
              data: [],
              currentPage: 1,
              lastPage: 1,
              totalRecord: 0);
    }
    if ((stateMap[event.convoId]?.currentPage ?? 1) <=
        (stateMap[event.convoId]?.lastPage ?? 1)) {
      AbsPaginationState<List<ConversationMessageModel>> updatedState =
          await callApiForPagination(
              absPaginationState: stateMap[event.convoId]!,
              apiCall: () => getIt<ChatRepository>().getAllMessage(
                    conversationId: event.convoId.toString(),
                    page: stateMap[event.convoId]!.currentPage,
                  ),
              isToRefresh: event.isToRefresh,
              fromJson: ConversationMessageModel.fromJson,
              onSuccess: (l) {},
              onFailure: (r) {});
      if (stateMap[event.convoId]?.currentPage == updatedState.currentPage) {
        updatedState = updatedState.copyWith(
            currentPage: (stateMap[event.convoId]?.currentPage ?? 1) + 1);
      }
      stateMap[event.convoId] = updatedState;
      emit(state.copyWith(converSationMap: {}));
      emit(state.copyWith(converSationMap: stateMap));
    }
  }

  void _resetStartConvoStatus(ResetStartConversationStatusEvent event,
      Emitter<GetAllConversationState> emit) {
    emit(state.copyWith(startConversation: initialState()));
  }

  void _startConversation(StartConversationEvent event,
      Emitter<GetAllConversationState> emit) async {
    emit(state.copyWith(
        startConversation: state.startConversation
            .copyWith(absNormalStatus: AbsNormalStatus.loading)));
    DynamicFailure respo = await getIt<ChatRepository>()
        .startConversation(receiverId: event.receiverId);
    respo.fold((l) {
      emit(state.copyWith(
          startConversation: state.startConversation.copyWith(
              data: int.tryParse(l.data['conversation_id'].toString()),
              absNormalStatus: AbsNormalStatus.success)));
    }, (r) {
      emit(state.copyWith(
          startConversation: state.startConversation
              .copyWith(absNormalStatus: AbsNormalStatus.error)));
    });
  }

  void _searchChatMember(
      ChatSearchEvent event, Emitter<GetAllConversationState> emit) async {
    emit(state.copyWith(
        chatSearchState: state.chatSearchState
            .copyWith(absNormalStatus: AbsNormalStatus.loading)));
    AbsNormalState<List<ChatSearchItemModel>> updatedState =
        await callApiForList(
            absNormalState: state.chatSearchState,
            apiCall: () => getIt<ChatRepository>()
                .searchMembers(searchData: event.searchData),
            fromJson: ChatSearchItemModel.fromJson,
            onSuccess: () {},
            onFailure: (r) {});
    emit(state.copyWith(chatSearchState: updatedState));
  }

  void _fetchAllConversation(FetchGetAllConversationEvent event,
      Emitter<GetAllConversationState> emit) async {
    if (state.getAllConversationStatus != GetAllConversationStatus.loading) {
      if (event.isRefresh) {
        emit(
          state.copyWith(
            allConversationList: [],
            currentPage: 1,
            lastPage: 1,
            totalItem: 0,
            getAllConversationStatus: GetAllConversationStatus.loading,
          ),
        );
      }

      if (state.currentPage <= state.lastPage) {
        DynamicFailure response =
            await getIt<ChatRepository>().getAllConversation(
          page: state.currentPage,
          isFromRefresh: event.isRefresh,
        );
        response.fold((l) {
          try {
            List<dynamic> responseData = l.data["data"];
            List<ChatHomeConversationItemModel> conversationList = [];
            conversationList.addAll(state.allConversationList);
            if (responseData.isNotEmpty) {
              for (var element in responseData) {
                ChatHomeConversationItemModel model =
                    ChatHomeConversationItemModel.fromJson(element);

                conversationList.add(model);
              }
            }
            Map data = l.data;

            if (l.data['meta'] != null &&
                l.data['meta'] is Map &&
                l.data['meta'].isNotEmpty) {
              emit(state.copyWith(
                currentPage: data["meta"]["current_page"] + 1,
                lastPage: data["meta"]["last_page"],
                totalItem: data["meta"]["to"],
                allConversationList: conversationList,
                getAllConversationStatus: GetAllConversationStatus.success,
              ));
            }
          } catch (e) {
            emit(state.copyWith(
              allConversationList: [],
              getAllConversationStatus: GetAllConversationStatus.failure,
            ));
          }
        }, (r) {
          emit(state.copyWith(
            allConversationList: [],
            getAllConversationStatus: GetAllConversationStatus.failure,
          ));
        });
      }
    }
  }

  void _addConversationToList(AddConversationToListEvent event,
      Emitter<GetAllConversationState> emit) async {
    List<ChatHomeConversationItemModel> f = [...state.allConversationList];
    f.removeWhere((element) => element.id == event.getAllConversationModel.id);
    f.insert(0, event.getAllConversationModel);
    emit(
      state.copyWith(
        allConversationList: f,
        getAllConversationStatus: GetAllConversationStatus.success,
      ),
    );
  }

  void _clearConversationState(ClearConversationState event,
      Emitter<GetAllConversationState> emit) async {
    emit(state.copyWith(
      allConversationList: [],
      getAllConversationStatus: GetAllConversationStatus.initial,
    ));
  }
}
