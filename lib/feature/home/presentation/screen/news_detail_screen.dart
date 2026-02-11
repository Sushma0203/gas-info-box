import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/carousel_slider_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_news_detail_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/video_player_widget.dart';

class NewsDetailArg {
  final String? title;
  final String? description;
  final String? imageUrl;

  NewsDetailArg({
    this.title,
    this.description,
    this.imageUrl,
  });
}

class NewsDetailScreenArg {
  final int? id;
  final String? name;

  NewsDetailScreenArg({
    this.id,
    this.name,
  });
}

class NewsDetailScreen extends StatefulWidget {
  final NewsDetailScreenArg? newsDetailArg;
  const NewsDetailScreen({super.key, this.newsDetailArg});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  @override
  void initState() {
    context
        .read<HomeNewsDetailCubit>()
        .fetchDetails(id: widget.newsDetailArg?.id ?? 0);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        showBackButton: true,
      ),
      body: BlocBuilder<HomeNewsDetailCubit, AbsNormalState<ArticleDao>>(
        builder: (context, state) {
          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            data: [state.data],
            onTapToRefresh: () {
              context.read<HomeNewsDetailCubit>().fetchDetails(
                    id: widget.newsDetailArg?.id ?? 0,
                  );
            },
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (state.data?.image?.endsWith('.mp4') ??
                      false ||
                          (state.data?.video?.endsWith('.mp4') ?? false)) ...{
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: VideoCarouselPlayer(
                          videoUrls: [state.data?.image ?? '']),
                    ),
                  } else ...{
                    10.verticalSpace,
                    ScreenPadding(
                      child: ImageRendererWidget(
                        url: state.data?.image ?? '',
                        borderRadius: 14.r,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        height: 250.h,
                      ),
                    )
                  },
                  ScreenPadding(
                    child: Column(
                      children: [
                        15.verticalSpace,
                        TextWidget(
                          isEnglish
                              ? (state.data?.title ?? '')
                              : (state.data?.titleNe ?? ''),
                          textType: TextTypeConstants.custom,
                          color: AppColors.primaryColor,
                          textOptions: TextOptions(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        20.verticalSpace,
                        state.data?.videoList?.isNotEmpty ?? false
                            ? AspectRatio(
                                aspectRatio: 16 / 9,
                                child: VideoCarouselPlayer(
                                  videoUrls: state.data?.videoList
                                          ?.map<String>((e) => e.videoUrl ?? '')
                                          .toList() ??
                                      [],
                                ),
                              )
                            : SizedBox(),
                        state.data?.imageList?.isNotEmpty ?? false
                            ? CarouselSliderWidget(
                                sliderImageList: state.data?.videoList
                                        ?.map((e) => CarouselSliderDao(
                                            imageUrl: e.imageUrl ?? ''))
                                        .toList() ??
                                    [],
                                height: 200.h,
                              )
                            : SizedBox(),
                        TextWidget(
                          state.data?.description ?? '',
                          textType: TextTypeConstants.custom,
                          color: AppColors.blackColor,
                          textOptions: TextOptions(
                            height: 1.5,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
