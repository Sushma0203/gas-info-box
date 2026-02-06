import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/presentation/screen/news_detail_screen.dart';

class NewsStoryWidget extends StatelessWidget {
  const NewsStoryWidget({super.key, required this.dataList});
  final List<ArticleDao> dataList;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextWidget(
          'न्यूज स्टोरी:',
          color: AppColors.primaryColor,
          textType: TextTypeConstants.heading,
        ),
        10.verticalSpace,
        CarouselSlider.builder(
            itemCount: dataList.length,
            itemBuilder: (_, index, __) {
              return GestureDetector(
                onTap: () => getIt<NavigationService>().pushNamed(
                  RouteName.newsDetailScreen,
                  arguments: NewsDetailScreenArg(
                    id: dataList[index].id,
                    name: dataList[index].title,
                    // title: title,
                    // description: body,
                    // imageUrl: imageUrl,
                  ),
                ),
                child: Container(
                  margin: EdgeInsets.only(right: 10.w),
                  child: ImageRendererWidget(
                    borderRadius: 0,
                    width: double.maxFinite,
                    fit: BoxFit.contain,
                    url: dataList[index].image ?? "",
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 150.h, // adjust to your preference
              enableInfiniteScroll: false,
              enlargeCenterPage: false,
              padEnds: false,
              viewportFraction: 0.5, // shows 2 images per page
              scrollPhysics: BouncingScrollPhysics(),
            ))
      ],
    );
  }
}
