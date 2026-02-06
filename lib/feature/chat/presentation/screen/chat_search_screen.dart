import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/chat/domain/dao/chat_search_item_model.dart';
import 'package:gas_flutter/feature/chat/domain/dao/get_all_conversation_model.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_state.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';

class ChatSearchScreen extends StatefulWidget {
  const ChatSearchScreen({super.key});

  @override
  State<ChatSearchScreen> createState() => _ChatSearchScreenState();
}

class _ChatSearchScreenState extends State<ChatSearchScreen> {
  @override
  void initState() {
    super.initState();
    getIt<GetAllConversationBloc>().add(ChatSearchEvent());
  }

  final TextEditingController _textCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppbarWidget(
          title: 'Chat Search',
        ),
        body: BlocListener<GetAllConversationBloc, GetAllConversationState>(
          listenWhen: (previous, current) =>
              previous.startConversation.absNormalStatus !=
              current.startConversation.absNormalStatus,
          listener: (context, state) {
            if (state.startConversation.absNormalStatus ==
                AbsNormalStatus.success) {
              getIt<NavigationService>().pushReplacementNamed(
                  RouteName.chatMessageScreen,
                  arguments: ChatHomeConversationItemModel(
                      id: state.startConversation.data));
              getIt<GetAllConversationBloc>()
                  .add(ResetStartConversationStatusEvent());
            }
          },
          child: BlocSelector<GetAllConversationBloc, GetAllConversationState,
              AbsNormalState<List<ChatSearchItemModel>>>(
            selector: (state) => state.chatSearchState,
            builder: (context, state) {
              return Column(
                children: [
                  10.verticalSpace,
                  TextFieldWidget(
                    onFieldSubmitted: (value) => getIt<GetAllConversationBloc>()
                        .add(ChatSearchEvent(searchData: value)),
                    controller: _textCtrl,
                    hintText: 'Search',
                  ),
                  10.verticalSpace,
                  Expanded(
                    child: AbsNormalView(
                      onTapToRefresh: () => getIt<GetAllConversationBloc>()
                          .add(ChatSearchEvent(searchData: _textCtrl.text)),
                      absNormalStatus: state.absNormalStatus,
                      data: state.data,
                      child: ListView.separated(
                          padding: EdgeInsets.only(right: 2.w),
                          shrinkWrap: true,
                          itemBuilder: (ctx, index) => ChatSearchItemWidget(
                                model:
                                    state.data?[index] ?? ChatSearchItemModel(),
                              ),
                          separatorBuilder: (_, __) => 10.verticalSpace,
                          itemCount: state.data?.length ?? 0),
                    ),
                  ),
                ],
              );
            },
          ).padHorizontal(horizontal: 10.h).padBottom(bottom: 10.h),
        ),
      ),
    );
  }
}

class ChatSearchItemWidget extends StatelessWidget {
  const ChatSearchItemWidget({super.key, required this.model});
  final ChatSearchItemModel model;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        getIt<GetAllConversationBloc>()
            .add(StartConversationEvent(receiverId: model.id ?? -1));
      },
      child: CardContainerWidget(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: CachedNetworkImage(
                imageUrl: model.imagePath ?? "",
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: 40,
                  height: 40,
                  color: Colors.grey[300],
                ),
                errorWidget: (_, __, ___) => Container(
                  width: 40,
                  height: 40,
                  color: Colors.grey[300],
                  child: Icon(Icons.person),
                ),
              ),
            ),
            20.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextWidget(model.name ?? ""),
                  TextWidget(model.mobileNo ?? ""),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
