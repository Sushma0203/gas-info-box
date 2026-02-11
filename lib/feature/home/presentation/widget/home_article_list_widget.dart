import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/light_background_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/datetime_utils.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/view_all_widget.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_article_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/news_story_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/screen/view_more_news_feed_screen.dart';
import 'package:gas_flutter/feature/home/presentation/widget/news_story_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'package:gas_flutter/feature/home/presentation/screen/news_detail_screen.dart';

class HomeArticleListWidget extends StatefulWidget {
  final DeparmentWardWiseNews? deparmentWiseNews;
  const HomeArticleListWidget({
    super.key,
    this.deparmentWiseNews,
  });

  @override
  State<HomeArticleListWidget> createState() => _HomeArticleListWidgetState();
}

class _HomeArticleListWidgetState extends State<HomeArticleListWidget> {
  @override
  void initState() {
    super.initState();

    fetchArticle(isRefresh: true);
  }

  void fetchArticle({
    bool isRefresh = false,
  }) {
    getIt<HomeArticleListCubit>().fetchArticle(
      isToRefresh: isRefresh,
      deparmentwiseNews: widget.deparmentWiseNews,
    );
    getIt<NewsStoryCubit>().fetchArticle(
      isToRefresh: isRefresh,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeArticleListCubit,
        AbsPaginationState<List<ArticleDao>>>(builder: (context, state) {
      // Step 1: Use a Map to group items by categoryId
      Map<int, List<ArticleDao>> groupedData = {};

      state.data?.forEach((ele) {
        if (ele.categoryId != null) {
          groupedData.putIfAbsent(ele.categoryId!, () => []).add(ele);
        }
      });
// Step 2: Convert to List<Map<int, List<ArticleDao>>>
      List<Map<int, List<ArticleDao>>> sortedData =
          groupedData.entries.map((entry) => {entry.key: entry.value}).toList();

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
        child: ListView(
          primary: false,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          children: [
            TextWidget(
              isEnglish
                  ? "Latest News & Updates"
                  : "ताजा समाचार र नविनतम अपडेट",
              textAlign: TextAlign.center,
              color: AppColors.primaryColor,
              textOptions: TextOptions(
                fontSize: 30.sp,
                fontWeight: FontWeight.w500,
              ),
              textType: TextTypeConstants.custom,
            ),
            10.verticalSpace,

            /// story
            BlocBuilder<NewsStoryCubit, AbsNormalState<List<ArticleDao>>>(
              builder: (context, newsStoryState) {
                return (newsStoryState.data ?? []).isEmpty
                    ? SizedBox.shrink()
                    : NewsStoryWidget(dataList: newsStoryState.data ?? []);
              },
            ),
            15.verticalSpace,

            /// Show original list if sortedData is empty
            if (sortedData.isEmpty)
              ListViewWidget<ArticleDao>(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                items: state.data ?? [],
                itemBuilder: (item, int index) {
                  return CardContainerWidget(
                    child: newsCard(
                      id: item.id ?? 0,
                      createdAt: item.createdAt ?? '',
                      title: item.title ?? '',
                      subtitle: item.titleNe ?? '',
                      body: item.description ?? '',
                      imageUrl: item.image ?? '',
                    ),
                  );
                },
              ),

            /// Show sorted sections
            if (sortedData.isNotEmpty)
              ...sortedData.map((section) {
                final categoryData = section.entries.first.value;
                final category = categoryData.first.category;
                // final categoryName =
                //     category?.name?.np ?? categoryData.first.categoryName ?? "";
                final categoryName = isEnglish
                    ? (category?.name?.en ?? '')
                    : (category?.name?.np ?? '');

                // print(' category name: ' + categoryName);
                return Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: CardContainerWidget(
                    borderRadius: 24,
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          ViewAllWidget(
                            onTap: () {
                              getIt<NavigationService>().pushNamed(
                                RouteName.viewMoreNewsFeedScreen,
                                arguments: ViewMoreViewModel(
                                  model: widget.deparmentWiseNews,
                                  category: category,
                                  categoryId: section.entries.first.key,
                                  categoryName: categoryName,
                                ),
                              );
                            },
                            titleWidget: TextWidget(
                              categoryName,
                              textType: TextTypeConstants.custom,
                              color: AppColors.primaryColor,
                              textOptions: TextOptions(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            title: categoryName,
                          ),
                          10.verticalSpace,
                          ListViewWidget<ArticleDao>(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            items: categoryData.length <= 2
                                ? categoryData
                                : categoryData.take(2).toList(),
                            itemBuilder: (item, int index) {
                              return newsCard(
                                id: item.id ?? 0,
                                createdAt: item.createdAt ?? '',
                                title: isEnglish
                                    ? (item.title ?? '')
                                    : (item.titleNe ?? ''),
                                subtitle: item.titleNe ?? '',
                                body: item.description ?? '',
                                imageUrl: item.image ?? '',
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      );
    });
  }
}

Widget newsCard({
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
      RouteName.newsDetailScreen,
      arguments: NewsDetailScreenArg(
        id: id,
        name: title,
        // title: title,
        // description: body,
        // imageUrl: imageUrl,
      ),
    );
  });
}
