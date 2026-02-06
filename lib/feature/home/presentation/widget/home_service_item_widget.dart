import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/asset_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';

class HomeServiceItemDao {
  String? title;
  String? description;
  String? asset;
  String? routeName;
  ColorModel? iconColor;
  PalikaLevel? representiveDao;
  IconData? icon;

  HomeServiceItemDao({
    this.asset,
    this.title,
    this.routeName,
    this.iconColor,
    this.representiveDao,
    this.description,
    this.icon,
  });
  HomeServiceItemDao.fromJson(Map<String, dynamic> json) {
    title = (isEnglish ? json['title_en'] : json['title_np']) ?? ['name_np'];
    asset = json['asset'] ?? json['logo'];
    routeName = json['routeName'];
  }
}

class HomeServiceItemWidget extends StatelessWidget {
  final HomeServiceItemDao dao;
  final VoidCallback onTap;
  final double? height;
  final double? width;
  const HomeServiceItemWidget(
      {super.key,
      required this.dao,
      required this.onTap,
      this.height,
      this.width});

  @override
  Widget build(BuildContext context) {
    return ShadowBorderContainer(
      width: 0.35.sw,
      borderRadius: 26.r,
      child: Column(
        children: [
          ImageRendererWidget(
            url: dao.asset,
            height: height,
            width: width,
          ),
          8.verticalSpace,
          Expanded(
            child: TextWidget(
              dao.title ?? '',
              textType: TextTypeConstants.custom,
              textOptions: TextOptions(fontSize: 12.sp),
              textAlign: TextAlign.center,
              // maxLines: 2,
              // overflow: TextOverflow.ellipsis,
            ),
          )
        ],
      ).padHorizontal(horizontal: 15.w).padVertical(
            vertical: 8.h,
          ),
    ).onTap(onTap);
  }
}
