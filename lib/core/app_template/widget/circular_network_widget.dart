import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/avatar_box_decoration.dart';
import 'package:gas_flutter/core/app_template/widget/network_image/default_name_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/extension/string_extension.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

class CircularCachedNetworkImage extends StatelessWidget {
  final String imageUrl;
  final String? fallBackString;
  final double? size;
  final BoxFit? fit;
  final PlaceholderWidgetBuilder? placeholder;
  final LoadingErrorWidgetBuilder? errorWidget;
  final bool isToEnableBorder;
  final ColorModel? bgColor;
  final String? defaultAsset;

  const CircularCachedNetworkImage({
    super.key,
    required this.imageUrl,
    this.fallBackString,
    this.size,
    this.fit,
    this.placeholder,
    this.errorWidget,
    this.isToEnableBorder = false,
    this.bgColor,
    this.defaultAsset,
  });

  @override
  Widget build(BuildContext context) {
    return AvatarBoxDecorationWidget(
      height: size,
      width: size,
      isToEnableBorder: isToEnableBorder,
      child: CachedNetworkImage(
        cacheKey: imageUrl,
        imageUrl: imageUrl,
        fit: fit ?? BoxFit.cover,
        placeholder: placeholder,
        errorWidget: errorWidget ??
            (BuildContext context, String url, Object error) => defaultAsset !=
                    null
                ? AvatarBoxDecorationWidget(
                    child: SvgImageRenderWidget(
                      svgImagePath: defaultAsset!,
                    ).padAll(value: 4.r),
                  )
                : DefaultNameImageWidget(
                    name: fallBackString?.toUpperCase().firstLetter() ?? 'N/A',
                    size: size,
                    bgColor: bgColor,
                  ),
      ),
    );
  }
}
