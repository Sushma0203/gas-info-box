import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_state.dart';
import 'package:gas_flutter/feature/chat/presentation/screen/chat_landing_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/abs_chat_conversation_list_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/start_conversation_widget.dart';

class ChatHomeConversationList extends AbsChatConversationList {
  const ChatHomeConversationList({super.key});

  @override
  State<ChatHomeConversationList> createState() =>
      _ChatHomeConversationListState();
}

class _ChatHomeConversationListState
    extends AbsChatConversationListState<ChatHomeConversationList> {
  @override
  void _deleteConversation(String conversationId) {
    getIt<GetAllConversationBloc>().add(
      DeleteConversation(
        conversationId: conversationId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllConversationBloc, GetAllConversationState>(
      builder: (context, state) {
        if (state.getAllConversationStatus ==
            GetAllConversationStatus.loading) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 10.w,
            ),
            child: BuildListViewCardShimmer(),
          );
        } else if (state.getAllConversationStatus ==
            GetAllConversationStatus.failure) {
          return Center(
            child: Text('Something went Wrong'),
          );
        } else if (state.getAllConversationStatus ==
                GetAllConversationStatus.success &&
            state.allConversationList.isNotEmpty) {
          return super.buildListWidget(
            context: context,
            allConversationList: state.allConversationList,
            navigateRoute: RouteName.chatMessageScreen,
            onDelete: _deleteConversation,
          );
        } else {
          return SizedBox(
            height: 0.7.sh,
            child: StartAConversationWidget(height: 0.5.sh),
          );
        }
      },
    );
  }
}
