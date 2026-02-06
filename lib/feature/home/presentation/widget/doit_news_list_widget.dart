import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/app_template/widget/pdf_viewer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/download_utils.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/domain/doit_news_model.dart';

class NewsListView extends StatefulWidget {
  final NewsModel newsModel;
  const NewsListView({Key? key, required this.newsModel}) : super(key: key);

  @override
  State<NewsListView> createState() => _NewsListViewState();
}

class _NewsListViewState extends State<NewsListView> {
  final ValueNotifier<bool> _isExtended = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return ScreenPadding(
      child: ValueListenableBuilder(
          valueListenable: _isExtended,
          builder: (context, extendValue, _) {
            return GestureDetector(
              onTap: () {
                _isExtended.value = !_isExtended.value;
              },
              child: ShadowBorderContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: TextWidget(
                              widget.newsModel.title ?? "-",
                              textType: TextTypeConstants.custom,
                              textOptions: TextOptions(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          !extendValue
                              ? Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 20.w,
                                  color: AppColors.blackColor.lightModeColor,
                                )
                              : Icon(
                                  Icons.keyboard_arrow_up_outlined,
                                  size: 20.w,
                                  color: AppColors.blackColor.lightModeColor,
                                )
                        ],
                      ),
                    ),
                    Visibility(
                      visible: extendValue,
                      child: Container(
                        padding: EdgeInsets.only(
                          bottom: 10.h,
                          left: 16.w,
                          right: 16.w,
                        ),
                        child: Column(
                          children: [
                            Text(
                              widget.newsModel.body ?? "",
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            if (widget.newsModel.body != null &&
                                widget.newsModel.body!.isNotEmpty)
                              10.verticalSpace,
                            if (widget.newsModel.supportingDocuments != null &&
                                widget
                                    .newsModel.supportingDocuments!.isNotEmpty)
                              Row(
                                children: [
                                  Expanded(
                                      child: TextWidget(
                                    "समर्थन कागजातहरू",
                                  )),
                                  10.verticalSpace,
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          var document =
                                              getImageUrlFromHtmlHref(widget
                                                  .newsModel
                                                  .supportingDocuments!);
                                          var encodedDOC =
                                              Uri.decodeFull(document!);
                                          getIt<NavigationService>().pushNamed(
                                            RouteName.pdfViewer,
                                            arguments: PdfArgumentModel(
                                                title: widget.newsModel.title,
                                                doc: encodedDOC
                                                    .split(",")
                                                    .first),
                                          );
                                        },
                                        child:
                                            Icon(Icons.remove_red_eye_outlined),
                                      ),
                                      10.horizontalSpace,
                                      InkWell(
                                          onTap: () {
                                            if (widget.newsModel
                                                        .supportingDocuments !=
                                                    null &&
                                                widget
                                                    .newsModel
                                                    .supportingDocuments!
                                                    .isNotEmpty) {
                                              var document =
                                                  getImageUrlFromHtmlHref(widget
                                                      .newsModel
                                                      .supportingDocuments!);
                                              var encodedDOC =
                                                  Uri.decodeFull(document!);
                                              DownloadUtils().downloadFile(
                                                  encodedDOC.split(",").first,
                                                  encodedDOC.split("/").last);
                                            }
                                          },
                                          child: SvgPicture.asset(AssetSource
                                              .defaultAssetsSource
                                              .documentSvg)),
                                    ],
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
    );
  }
}
