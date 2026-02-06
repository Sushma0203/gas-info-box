import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/tab_bar_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/string_extension.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/authentication_required_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/notification/constant/notification_constants.dart';
import 'package:gas_flutter/feature/notification/domain/notification_model.dart';
import 'package:gas_flutter/feature/notification/presentation/cubit/my_notification_cubit.dart';
import 'package:gas_flutter/feature/notification/presentation/cubit/notification_tab_cubit.dart';
import 'package:gas_flutter/feature/notification/presentation/widget/notification_item_widget.dart';
import 'package:gas_flutter/feature/notification/presentation/widget/notification_tabbar_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final ValueNotifier<String> _selectedType =
      ValueNotifier<String>(NotificationConstants.unseen);
  @override
  void initState() {
    super.initState();
    fetchNotification(
      isRefresh: true,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _selectedType.value = NotificationConstants.unseen;
    });
  }

  void fetchNotification({
    bool isRefresh = false,
    String type = NotificationConstants.all,
  }) {
    getIt<MyNotificationCubit>().fetchNotificationList(
      isToRefresh: isRefresh,
      type: type,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        showBackButton: false,
        title: l10.notification,
      ),
      body: AuthenticationRequiredWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.verticalSpace,
            NotificationTabbarWidget(
              onTap: (tabBarModel) {
                fetchNotification(
                  isRefresh: true,
                  type: tabBarModel?.slug ?? NotificationConstants.all,
                );
              },
            ),
            10.verticalSpace,
            TabBarWidget(
                showCount: true,
                backgroundColor: AppColors.primaryColor,
                borderColor: AppColors.borderColor,
                selectedFontColor: AppColors.whiteColor,
                selectedBorderColor: AppColors.primaryColor,
                selectedTabIndex:
                    _selectedType.value == NotificationConstants.unseen ? 0 : 1,
                tabType: TabType.box,
                dividerColor: AppColors.primaryColor,
                onTap: (val) {
                  if ((val?.slug ?? "").isNotEmpty) {
                    _selectedType.value = val!.slug;
                  }
                },
                tabItems: [
                  TabBarModel(
                    rank: 1,
                    slug: NotificationConstants.unseen,
                    title: NotificationConstants.unseen.toCapitalized(),
                  ),
                  TabBarModel(
                    rank: 2,
                    slug: NotificationConstants.seen,
                    title: NotificationConstants.seen.toCapitalized(),
                  )
                ]).padHorizontal(
              horizontal: 10.w,
            ),
            ValueListenableBuilder(
                valueListenable: _selectedType,
                builder: (_, selectedItem, __) {
                  return Expanded(
                    child: BlocBuilder<
                        MyNotificationCubit,
                        AbsPaginationState<
                            Map<String, List<NotificationModel>>>>(
                      builder: (context, state) {
                        Map<String, List<NotificationModel>> grouped =
                            groupByDate(state.data?[selectedItem] ?? []);
                        return AbsPaginationView(
                          absNormalStatus: state.absNormalStatus,
                          onTapToRefresh: () {
                            fetchNotification(
                              isRefresh: true,
                              type: getIt<NotificationTabCubit>().state,
                            );
                          },
                          data: state.data?[selectedItem] ?? [],
                          onLoadMore: () {
                            fetchNotification(
                              type: getIt<NotificationTabCubit>().state,
                            );
                          },
                          child: ListView(
                            children: grouped.entries.map((entry) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 16, top: 16),
                                    child: TextWidget(
                                      entry.key,
                                      textType: TextTypeConstants.custom,
                                      textOptions: TextOptions(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  ...entry.value.map((n) =>
                                      NotificationItemWidget(notification: n)),
                                ],
                              );
                            }).toList(),
                          ),
                        );
                      },
                    ),
                  );
                })
          ],
        ),
      ),
    );
  }
}
