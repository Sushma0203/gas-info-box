import 'package:flutter/material.dart';

class AssetRendererWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final String asset;
  final BoxFit? fit;
  final Color? color;
  const AssetRendererWidget({
    super.key,
    this.height,
    this.width,
    required this.asset,
    this.fit,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      height: height,
      width: width,
      fit: fit,
      color: color,
    );
  }
}
