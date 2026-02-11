import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_article_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_article_list_widget.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';

class ViewMoreViewModel {
  final int? categoryId;
  final String? categoryName;
  final Category? category;
  final DeparmentWardWiseNews? model;
  ViewMoreViewModel({
    this.categoryId,
    this.categoryName,
    this.category,
    this.model,
  });
}

class ViewMoreNewsFeedScreen extends StatefulWidget {
  const ViewMoreNewsFeedScreen({
    super.key,
    required this.viewModel,
  });
  final ViewMoreViewModel viewModel;
  @override
  State<ViewMoreNewsFeedScreen> createState() => _ViewMoreNewsFeedScreenState();
}

class _ViewMoreNewsFeedScreenState extends State<ViewMoreNewsFeedScreen> {
  @override
  void initState() {
    super.initState();
    fetchArticle(isRefresh: true);
  }

  @override
  void dispose() {
    getIt<HomeArticleListCubit>().fetchArticle(
        isToRefresh: true, deparmentwiseNews: widget.viewModel.model);
    super.dispose();
  }

  void fetchArticle({
    bool isRefresh = false,
  }) {
    getIt<HomeArticleListCubit>().fetchArticle(
      isToRefresh: isRefresh,
      deparmentwiseNews: DeparmentWardWiseNews(
          categoryId: widget.viewModel.categoryId ?? -1, id: -1, type: ""),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FEFF),
      appBar: AppbarWidget(
        title: isEnglish
            ? (widget.viewModel.category?.name?.np ?? '')
            : (widget.viewModel.category?.name?.en ?? ''),
        // widget.viewModel.categoryName ??
        //     widget.viewModel.category?.name?.np ??
        //     "",
      ),
      body: BlocBuilder<HomeArticleListCubit,
          AbsPaginationState<List<ArticleDao>>>(
        builder: (context, state) {
          return AbsPaginationView(
            loadingWidget: ShimmerWidget(
              shimmerType: ShimmerType.basicListItem,
            ),
            isToHideRefresh: false,
            absNormalStatus: state.absNormalStatus,
            data: state.data ?? [],
            onLoadMore: () {
              fetchArticle();
            },
            onTapToRefresh: () {
              fetchArticle(
                isRefresh: true,
              );
            },
            child: ListViewWidget<ArticleDao>(
              items: state.data ?? [],
              itemBuilder: (item, int index) {
                return CardContainerWidget(
                  child: newsCard(
                    id: item.id ?? 0,
                    createdAt: item.createdAt ?? '',
                    title:
                        isEnglish ? (item.title ?? '') : (item.titleNe ?? ''),
                    subtitle: item.titleNe ?? '',
                    body: item.description ?? '',
                    imageUrl: item.image ?? '',
                  ),
                );
              },
            ).padHorizontal().padTop(top: 10),
          );
        },
      ),
    );
  }
}
