import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

class ProfileContentItemWidget extends StatelessWidget {
  final String asset;
  final String title;
  final IconData? icon;
  final VoidCallback onTap;
  const ProfileContentItemWidget({
    super.key,
    required this.asset,
    required this.title,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AuthorListTileWidget(
      authorListTileModel: AuthorListTileModel(
        titleConfig: AuthorTitleConfig(
          prefixWidget: icon != null
              ? Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                      color: AppColors.lightGreyColor.lightModeColor,
                      borderRadius: BorderRadius.circular(20.r)),
                  child: Icon(
                    icon,
                    color: AppColors.primaryColor.lightModeColor,
                  )).padRight(
                  right: 10.w,
                )
              : null,
          title: title,
          suffixWidget: SvgImageRenderWidget(
            svgColor: AppColors.primaryColor,
            svgImagePath: AssetSource.defaultAssetsSource.chevronRightSvg,
          ),
        ),
      ),
    ).onTap(
      onTap,
    );
  }
}
