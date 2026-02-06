import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/asset_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/html_render_widget.dart';
import 'package:gas_flutter/core/app_template/widget/light_background_widget.dart';
import 'package:gas_flutter/core/app_template/widget/pagination_ui/smart_pull_to_refresh.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_article_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_article_list_widget.dart';

class NewsNoticeScreen extends StatefulWidget {
  const NewsNoticeScreen({super.key});

  @override
  State<NewsNoticeScreen> createState() => _NewsNoticeScreenState();
}

class _NewsNoticeScreenState extends State<NewsNoticeScreen> {
  ScrollController? scrollController;
  @override
  void initState() {
    // TODO: implement initState
    fetchArticle();
    super.initState();
  }

  void fetchArticle({
    bool isRefresh = false,
  }) {
    getIt<HomeArticleListCubit>().fetchArticle(
      isToRefresh: isRefresh,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FEFF),
      appBar: AppbarWidget(
        title: l10.news_notice,
        showBackButton: false,
      ),
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverFillRemaining(
            child: HomeArticleListWidget(),
          ),
        ],
      ),
    );
  }
}
