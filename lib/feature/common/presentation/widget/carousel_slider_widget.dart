import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/courser_slider_indicator_widget.dart';

class CarouselSliderDao {
  final String imageUrl;

  CarouselSliderDao({required this.imageUrl});
}

class CarouselSliderWidget extends StatefulWidget {
  final double? viewPortionFraction;
  final double? height;
  final bool isToCenter;
  final List<CarouselSliderDao> sliderImageList;
  const CarouselSliderWidget({
    super.key,
    required this.sliderImageList,
    this.viewPortionFraction,
    this.height,
    this.isToCenter = false,
  });

  @override
  State<CarouselSliderWidget> createState() => CarouselSliderWidgetState();
}

class CarouselSliderWidgetState extends State<CarouselSliderWidget> {
  final ValueNotifier<int> _currentIndexNotifier = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        10.verticalSpace,
        CarouselSlider.builder(
          options: CarouselOptions(
            enlargeCenterPage: widget.isToCenter,
            autoPlay: widget.sliderImageList.length > 1,
            viewportFraction: widget.viewPortionFraction ?? 0.6,
            aspectRatio: 2.0,
            // padEnds: false, // Important: removes padding at the ends

            initialPage: 0,
            height: widget.height ?? 120.h,
            clipBehavior: Clip.hardEdge,
            enableInfiniteScroll: widget.sliderImageList.length > 1,
            onPageChanged: (index, reason) {
              _currentIndexNotifier.value = index;
            },
          ),
          itemCount: widget.sliderImageList.length,
          itemBuilder: (context, index, i) {
            final CarouselSliderDao dao = widget.sliderImageList[index];
            return InkWell(
              onTap: () {},
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.only(right: 0.w),
                  child: CachedNetworkImage(
                    imageUrl: dao.imageUrl ?? '',
                    fit: BoxFit.cover,
                    imageBuilder: (context, imageProvider) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                    errorWidget: (context, url, error) => Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            width: 0.4,
                          )),
                      child: SvgPicture.asset(
                        AssetSource.defaultAssetsSource.gallerySvg,
                        fit: BoxFit.contain,
                        color: Color.fromARGB(255, 179, 183, 195),
                        height: 50.h,
                      ),
                    ),
                  ),
                ),
              ),
            ).padRight(
              right: 8.w,
            );
          },
        ),
        10.verticalSpace,
        ValueListenableBuilder<int>(
          valueListenable: _currentIndexNotifier,
          builder: (context, currentIndex, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.sliderImageList.length,
                (index) => CourserSliderIndicatorWidget(
                  index: index,
                  currentIndex: currentIndex,
                ),
              ),
            );
          },
        ),
        10.verticalSpace,
      ],
    );
  }
}
