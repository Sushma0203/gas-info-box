import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';

class NetworkImageCacheWidget extends StatelessWidget {
  final String imageUrl;
  final String? placeholder;
  final double? width;
  final double? height;
  final BoxFit? fit;
  const NetworkImageCacheWidget({
    super.key,
    required this.imageUrl,
    this.placeholder,
    this.width,
    this.height,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      height: height,
      fit: fit,
      width: width,
      errorWidget: (context, url, i) => Image.asset(
        placeholder ?? AssetSource.appIconPng,
        height: height,
        fit: fit,
        width: width,
        // width: 50.w,
      ),
      placeholder: (context, url) => Image.asset(
        placeholder ?? AssetSource.appIconPng,
        height: height,
        fit: fit,
        width: width,
      ),
    );
  }
}
