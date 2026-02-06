import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';

class NoDataFoundWidget extends StatelessWidget {
  final String? msg;

  const NoDataFoundWidget({super.key, this.msg});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SvgImageRenderWidget(
            svgImagePath: AssetSource.defaultAssetsSource.noDataSvg,
            height: 80.h,
            width: 80.w,
          ),
          10.verticalSpace,
          TextWidget(
            msg ?? 'No Data Found',
          ),
        ],
      ),
    );
  }
}
