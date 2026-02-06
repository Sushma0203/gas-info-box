import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/pagination_ui/smart_listview_with_pagination.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/screen/group_chat_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_list_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/group_chat_list_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:shimmer/shimmer.dart';

class _BasicCardShimmer extends StatelessWidget {
  const _BasicCardShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      // baseColor: const Color(0xFF61677A),
      // highlightColor: Color(0xFF1F1F1F),

      baseColor: Color(0xFFA4BAB7),
      highlightColor: Colors.grey,
      child: Container(
        width: 80.w,
        height: 80.h,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: Color(0xFF1F1F1F),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class BuildListViewCardShimmer extends StatelessWidget {
  const BuildListViewCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return _BasicCardShimmer();
        },
      ),
    );
  }
}

// ignore: must_be_immutable
class ChatLandingScreen extends StatefulWidget {
  bool showBackButton;
  static const String routeName = 'chat-home';

  ChatLandingScreen({super.key, this.showBackButton = false});

  @override
  State<ChatLandingScreen> createState() => _ChatLandingScreenState();
}

class _ChatLandingScreenState extends State<ChatLandingScreen> {
  @override
  void initState() {
    onRefreshFunc();

    super.initState();
  }

  onRefreshFunc() {
    getIt<GetAllConversationBloc>()
        .add(FetchGetAllConversationEvent(isRefresh: true));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GroupChatAddParticipantsScreen(
            argModel: GroupChatAddParticipantsArgModel(
              isFromCreateUserGroup: true,
            ),
          ),
        ),
      );
        },
        label: Text('Create Group'),
      ),
      appBar: AppbarWidget(
        title: 'Chat',
        elevation: 0,
        showBackButton: widget.showBackButton,
        action: [
          // if (getIt<MyProfileCubit>().state.myProfileState.data?.role ==
          //     AuthConstant.administrator) ...[
          IconButton(
            onPressed: () {
              getIt<NavigationService>().pushNamed(RouteName.chatSearchScreen);
            },
            icon: Icon(
              Icons.search,
              color: AppColors.whiteColor.lightModeColor,
            ),
          )
          ]
        // ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: RefreshIndicator(
          onRefresh: () async {
            onRefreshFunc();
          },
          child: SmartListViewWithPagination(
            onLoading: () {
              getIt<GetAllConversationBloc>().add(
                FetchGetAllConversationEvent(),
              );
            },
            onRefresh: () {},
            showRefresh: false,
            child: CustomScrollView(
              slivers: [
                // SliverToBoxAdapter(
                //   child: Container(
                //       padding: EdgeInsets.all(10.w),
                //       height: 130.h,
                //       child: GroupChatGroupsListWidget()),
                // ),
                // SliverToBoxAdapter(
                //   child: 10.verticalSpace,
                // ),
                SliverAppBar(
                  automaticallyImplyLeading: false,
                  elevation: 0,
                  toolbarHeight: 100.h,
                  backgroundColor: getColorByTheme(
                    context: context,
                    colorClass: AppColors.whiteColor,
                  ),
                  pinned: false,
                  title: SizedBox(
                    height: 100.h,                                   
                    child: //TextWidget(' here will be the group chat'), 
                        GroupChatGroupsListWidget(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: ChatHomeConversationList(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
