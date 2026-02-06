import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/chat/domain/dao/chat_search_item_model.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';
import 'package:gas_flutter/feature/chat/domain/dao/get_all_conversation_model.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';

enum GetAllConversationStatus { initial, loading, success, failure }

enum DeleteConversationStatus { initial, loading, success, failure }

class GetAllConversationState extends Equatable {
  GetAllConversationState(
      {this.allConversationList = const [],
      this.totalConversationList = const [],
      this.deleteConversationStatus = DeleteConversationStatus.initial,
      this.getAllConversationStatus = GetAllConversationStatus.initial,
      required this.chatSearchState,
      required this.startConversation,
      this.currentPage = 1,
      this.lastPage = 1,
      this.totalItem = 0,
      required this.converSationMap});

  final List<ChatHomeConversationItemModel> allConversationList;
  GetAllConversationStatus getAllConversationStatus;
  final DeleteConversationStatus deleteConversationStatus;
  final int currentPage, lastPage, totalItem;
  final List<ChatHomeConversationItemModel> totalConversationList;
  final AbsNormalState<List<ChatSearchItemModel>> chatSearchState;
  final AbsNormalState<int> startConversation;
  final Map<int, AbsPaginationState<List<ConversationMessageModel>>>
      converSationMap;

  @override
  List<Object> get props => [
        allConversationList,
        getAllConversationStatus,
        totalConversationList,
        deleteConversationStatus,
        currentPage,
        lastPage,
        totalItem,
        chatSearchState,
        startConversation,
        converSationMap,
      ];

  GetAllConversationState copyWith({
    List<ChatHomeConversationItemModel>? allConversationList,
    List<ChatHomeConversationItemModel>? totalConversationList,
    GetAllConversationStatus? getAllConversationStatus,
    DeleteConversationStatus? deleteConversationStatus,
    int? currentPage,
    int? lastPage,
    int? totalItem,
    AbsNormalState<List<ChatSearchItemModel>>? chatSearchState,
    AbsNormalState<int>? startConversation,
    Map<int, AbsPaginationState<List<ConversationMessageModel>>>?
        converSationMap,
  }) {
    return GetAllConversationState(
      allConversationList: allConversationList ?? this.allConversationList,
      getAllConversationStatus:
          getAllConversationStatus ?? this.getAllConversationStatus,
      totalConversationList:
          totalConversationList ?? this.totalConversationList,
      deleteConversationStatus:
          deleteConversationStatus ?? this.deleteConversationStatus,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      totalItem: totalItem ?? this.totalItem,
      chatSearchState: chatSearchState ?? this.chatSearchState,
      startConversation: startConversation ?? this.startConversation,
      converSationMap: converSationMap ?? this.converSationMap,
    );
  }
}

class GetAllConversationInitial extends GetAllConversationState {
  GetAllConversationInitial()
      : super(
            converSationMap: {},
            chatSearchState: initialState(),
            startConversation: initialState());
}
