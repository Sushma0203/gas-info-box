import 'dart:convert';
import 'dart:developer';

import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class PusherService {
  static final PusherService _instance = PusherService._internal();
  factory PusherService() => _instance;
  PusherService._internal();

  late final PusherChannelsFlutter _pusher;
  bool _isConnected = false;
  final List<String> _subscribedChannels = [];

  Future<void> init() async {
    if (_isConnected) return;

    _pusher = PusherChannelsFlutter.getInstance();

    try {
      await _pusher.init(
        apiKey: 'f1ef082920bf4ad313ae',
        cluster: 'ap2',
        onConnectionStateChange: (currentState, previousState) {
          log("pusher:::::: Pusher Connection: $currentState");
        },
        onEvent: _onEvent,
        onSubscriptionSucceeded: (channel, data) {
          log("pusher:::::: Subscribed to $channel ${data}");
        },
        onError: (message, code, exception) {
          log("pusher:::::: Pusher error: $message");
        },
        authParams: {
          'headers': {
            'Authorization':
                'Bearer ${getString(key: SharedPrefsKeys.accessToken)}',
          },
        },
        useTLS: true,
        logToConsole: true,
      );

      await _pusher.connect();
      _isConnected = true;
      log("pusher:::::: Pusher connected.");
    } catch (e) {
      log("pusher:::::: Pusher init error: $e");
    }
  }

  void _onEvent(PusherEvent event) {
    log("pusher:::::: Event on ${event.channelName}: ${event.eventName} => ${event.data} ");

    /// for chat list item event
    if (event.data != null && event.channelName.contains('conversations.')) {
      final dynamic data = json.decode(event.data!);
      if (data.containsKey('conversations') &&
          data['conversations'].containsKey('conversations')) {
        List<ChatHomeConversationItemModel> msgmodelList = [];

        if (data['conversations']['conversations'] is List &&
            data['conversations']['conversations'].isNotEmpty) {
          try {
            data['conversations']['conversations'].forEach(
                (ele) => msgmodelList.add(ChatHomeConversationItemModel(
                      id: ele['id'],
                      isGroup: ele['is_group'],
                      lastMessage: LastMessage(
                        conversationId: ele['id'],
                        message: ele['last_message'],
                        status: ele['status'],
                        user: User(name: ele['name']),
                        updatedAt: ele['updated_at'],
                      ),
                      name: ele['name'],
                      status: ele['status'],
                      unreadCount: ele['total_unseen_messages'],
                      updatedAt: ele['updated_at'],
                      uuid: ele['uuid'],
                    )));
          } catch (err) {
            log("pusher parsing error::::::: $err");
          }
        }
        if (msgmodelList.isNotEmpty) {
          getIt<GetAllConversationBloc>()
              .add(UpdateMessageListFromSocketEvent(msgList: msgmodelList));
        }
      }
    }

    /// for chat detail screen event
    if (event.data != null && event.channelName.contains('conversation.')) {
      final data = json.decode(event.data!);
      if (data.containsKey('message')) {
        ConversationMessageModel msgmodel = ConversationMessageModel();
        try {
          msgmodel = ConversationMessageModel.fromJson(data['message']);
        } catch (err) {
          log("pusher parsing error::::::: $err");
        }
        if (msgmodel.id != null) {
          getIt<GetAllConversationBloc>().add(UpdateMessageFromSocketEvent(
              convoId: msgmodel.conversationId ?? -1, messageModel: msgmodel));
        }
      }
      if (data.containsKey('viewed_by')) {
        getIt<GetAllConversationBloc>()
            .add(MarkAsSeenEvent(convoId: data['conversation_id']));
      }
    }
  }

  /// used in chat list screen
  Future<void> subscribeToConversationList({required String userId}) async {
    final channelName = "conversations.$userId";
    if (_subscribedChannels.contains(channelName)) return;
    if (!_subscribedChannels.contains(channelName)) {
      try {
        await _pusher.subscribe(channelName: channelName);
        _subscribedChannels.add(channelName);
      } catch (e) {
        log("pusher:::::: Error subscribing to $channelName: $e");
      }
    }
  }

  Future<void> unsubscribeConversationList({required String userId}) async {
    if (_subscribedChannels.contains("conversations.$userId")) {
      await _pusher.unsubscribe(channelName: "conversations.$userId");
      _subscribedChannels.remove("conversations.$userId");
      log("pusher:::::: Unsubscribed from conversations.$userId}");
    }
  }

  /// used in chat detail
  Future<void> subscribeToConversation({required String conversationId}) async {
    final channelName = "conversation.$conversationId";
    if (_subscribedChannels.contains(channelName)) return;

    try {
      await _pusher.subscribe(channelName: channelName);
      _subscribedChannels.add(channelName);
    } catch (e) {
      log("pusher:::::: Error subscribing to $channelName: $e");
    }
  }

  Future<void> unsubscribeConversation({required String conversationId}) async {
    if (_subscribedChannels.contains("conversation.$conversationId")) {
      await _pusher.unsubscribe(channelName: "conversation.$conversationId");
      _subscribedChannels.remove("conversation.$conversationId");
      log("pusher:::::: Unsubscribed from conversation.$conversationId}");
    }
  }

  Future<void> disconnect() async {
    if (_isConnected) {
      await _pusher.disconnect();
      _subscribedChannels.clear();
      _isConnected = false;
    }
  }
}
