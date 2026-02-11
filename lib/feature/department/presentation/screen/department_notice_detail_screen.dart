import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/html_render_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_artice_detail_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_notice_detail_cubit.dart';

class DepartmentNoticeDetailScreen extends StatefulWidget {
  final int noticeId;
  const DepartmentNoticeDetailScreen({super.key, required this.noticeId});

  @override
  State<DepartmentNoticeDetailScreen> createState() =>
      _DepartmentNoticeDetailScreenState();
}

class _DepartmentNoticeDetailScreenState
    extends State<DepartmentNoticeDetailScreen> {
  @override
  void initState() {
    context
        .read<HomeNoticeDetailCubit>()
        .fetchNotice(id: widget.noticeId.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(),
      body: BlocBuilder<HomeArticeDetailCubit, AbsNormalState<ArticleDao>>(
        builder: (context, state) {
          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {},
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: NetworkImageCacheWidget(
                    imageUrl: '',
                  ),
                ),
                HtmlWidgetRenderWidget(
                  html: state.data?.description ?? '',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
