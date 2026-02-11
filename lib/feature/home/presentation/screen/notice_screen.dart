import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/light_background_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_notice_detail_screen.dart';
import 'package:gas_flutter/feature/home/domain/model/notice_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_notice_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/screen/notice_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_article_list_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

class NoticeScreen extends StatefulWidget {
  const NoticeScreen({super.key});

  @override
  State<NoticeScreen> createState() => _NoticeScreenState();
}

class _NoticeScreenState extends State<NoticeScreen> {
  @override
  void initState() {
    fetchNotice(isRefresh: true);
    super.initState();
  }

  void fetchNotice({
    bool isRefresh = false,
  }) {
    getIt<HomeNoticeListCubit>().fetchNotice(
      isToRefresh: isRefresh,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: isEnglish ? 'Notices' : 'सूचना',
      ),
      body:
          BlocBuilder<HomeNoticeListCubit, AbsPaginationState<List<NoticeDao>>>(
        builder: (context, state) {
          return AbsPaginationView(
            loadingWidget: ShimmerWidget(
              shimmerType: ShimmerType.basicListItem,
            ),
            isToHideRefresh: false,
            absNormalStatus: state.absNormalStatus,
            data: state.data ?? [],
            onLoadMore: () {
              fetchNotice();
            },
            onTapToRefresh: () {
              fetchNotice(
                isRefresh: true,
              );
            },
            child: ScreenPadding(
              child: ListViewWidget<NoticeDao>(
                items: state.data ?? [],
                itemBuilder: (item, int index) {
                  return noticeCard(
                    id: item.id ?? 0,
                    createdAt: item.createdAt ?? '',
                    title:
                        isEnglish ? (item.notice ?? '') : (item.noticeNe ?? ''),
                    subtitle: item.noticeNe ?? '',
                    body: item.description ?? '',
                    imageUrl: item.imagePath ?? '',
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget noticeCard({
    required String title,
    required String subtitle,
    required String body,
    required String createdAt,
    required String imageUrl,
    required int id,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image + Title + Subtitle
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LightBackGroundWidget(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: ImageRendererWidget(
                  url: imageUrl,
                  height: 65.h,
                  width: 60.w,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    title,
                    textType: TextTypeConstants.custom,
                    maxLines: 2,
                    textOptions: TextOptions(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      if (createdAt.isNotEmpty)
                        TextWidget(
                          timeago.format(DateTime.parse(createdAt)),
                        ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
      ],
    ).padAll().onTap(() {
      getIt<NavigationService>().pushNamed(
        RouteName.noticeDetailScreen,
        arguments: NoticeDetailScreenArg(id.toString()),
      );

      // getIt<NavigationService>().pushNamed(
      //   RouteName.noticeDetailScreen,
      //   arguments: DepartmentNoticeDetailScreen(
      //     noticeId: id,
      //   ),
      // );
    });
  }
}
