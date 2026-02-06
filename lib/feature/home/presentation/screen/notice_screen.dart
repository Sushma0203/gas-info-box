import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/notice_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_notice_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_article_list_widget.dart';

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
        title: 'सूचना',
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
                  return newsCard(
                    id: item.id ?? 0,
                    createdAt: item.createdAt ?? '',
                    title: (isEnglish ? item.notice : item.noticeNe) ?? '',
                    imageUrl: item.imagePath ?? '',
                    subtitle: item.description ?? '',
                    body: item.description ?? '',
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
