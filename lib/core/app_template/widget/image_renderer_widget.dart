import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/asset_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';

class ImageRendererWidget extends StatelessWidget {
  final String? url;
  final double? height;
  final double? width;
  final double? borderRadius;
  final BoxFit? fit;
  final String? placeholder;
  final bool isCircular;
  const ImageRendererWidget({
    super.key,
    this.url,
    this.height,
    this.width,
    this.borderRadius,
    this.fit,
    this.placeholder,
    this.isCircular = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: getColorByTheme(
          context: context,
          colorClass: AppColors.lightGreyColor,
        ),
        borderRadius:
            BorderRadius.circular(isCircular ? 50.r : borderRadius ?? 12),
      ),
      child: (url?.startsWith('http') ??
              false || (url?.startsWith('https') ?? false))
          ? isCircular
              ? CircularCachedNetworkImage(
                  imageUrl: url ?? '',
                  size: height ?? 50.h,
                  placeholder: (context, val) => Image.asset(
                    placeholder ?? AssetSource.appIconPng,
                    height: height ?? 50.h,
                    width: width ?? 50.w,
                    fit: fit,
                  ),
                  fit: fit,
                )
              : NetworkImageCacheWidget(
                  imageUrl: url ?? '',
                  height: height ?? 50.h,
                  width: width ?? 50.w,
                  fit: fit,
                  placeholder: placeholder,
                )
          : url?.contains('data/user/0') ?? false
              ? Image.file(
                  File(url ?? ''),
                  height: height ?? 50.h,
                  width: width ?? 50.w,
                  fit: fit,
                )
              : url?.endsWith('.png') ?? false
                  ? AssetRendererWidget(
                      asset: url ?? AssetSource.appIconPng,
                      height: height ?? 50.h,
                      width: width ?? 50.w,
                      fit: fit,
                    )
                  : url?.endsWith('svg') ?? false
                      ? SvgImageRenderWidget(
                          svgImagePath: url ?? '',
                          height: height ?? 50.h,
                          width: width ?? 50.w,
                          fit: fit,
                        )
                      : AssetRendererWidget(
                          fit: fit,
                          asset: AssetSource.appIconPng,
                          height: height ?? 50.h,
                          width: width ?? 50.w,
                        ),
    );
  }
}
