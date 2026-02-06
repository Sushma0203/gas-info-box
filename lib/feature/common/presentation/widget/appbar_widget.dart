import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';

// ignore: must_be_immutable
class AppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final TabBar? bottom;
  final Color? backgroundColor;
  final double appbarHeight;
  final Widget? customLeadingWidget;
  final Widget? customTitleWidget;
  bool showNotification;
  bool showBackButton;

  bool showCustomBackButton;
  bool showProfileIcon;
  Color? shadowColor;
  final String? title;
  final List<Widget> action;
  bool isCenterTitle;
  VoidCallback? backButttonPress;
  double elevation;
  double? titleSpacing;
  double? toolbarHeight;
  bool showSearch;
  VoidCallback? onSearchTapped;
  Widget? searchWidget;
  final ColorModel? titleFontColor;
  final double? titleFontSize;

  // final String? userProfileName;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;
  final ColorModel? foregroundColor;
  double? leadingWidth;

  bool enablePrimaryBgColor;

  AppbarWidget({
    super.key,
    this.bottom,
    this.showBackButton = true,
    this.showCustomBackButton = false,
    this.titleSpacing,
    this.onSearchTapped,
    this.toolbarHeight,
    this.appbarHeight = 50,
    this.showSearch = false,
    this.leadingWidth,
    this.searchWidget,
    this.backButttonPress,
    this.backgroundColor,
    this.customLeadingWidget,
    this.isCenterTitle = false,
    this.showNotification = false,
    this.showProfileIcon = false,
    this.customTitleWidget,
    this.title,
    this.action = const <Widget>[],
    this.elevation = 5,
    this.titleFontColor,
    this.titleFontSize,
    // this.userProfileName,
    this.onNotificationTap,
    this.onProfileTap,
    this.foregroundColor,
    this.shadowColor,
    this.enablePrimaryBgColor = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shadowColor: shadowColor,
      backgroundColor: enablePrimaryBgColor
          ? AppColors.primaryColor.lightModeColor
          : backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      automaticallyImplyLeading: showBackButton,
      leading: showProfileIcon
          ? CircularCachedNetworkImage(
              isToEnableBorder: true,
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwmG52pVI5JZfn04j9gdtsd8pAGbqjjLswg&s',
              size: 30.h,
            )
          : showBackButton == false && showCustomBackButton
              ? Icon(
                  Icons.arrow_back,
                  color: enablePrimaryBgColor
                      ? AppColors.whiteColor.lightModeColor
                      : AppColors.blackColor.lightModeColor,
                ).onTap(() {
                  if (backButttonPress != null) {
                    backButttonPress!();
                  }
                })
              : null,
      iconTheme: IconThemeData(
          color: getColorByTheme(
              context: context,
              colorClass: enablePrimaryBgColor
                  ? AppColors.whiteColor
                  : AppColors.blackColor)),
      elevation: elevation,
      foregroundColor: getColorByTheme(
        context: context,
        colorClass: foregroundColor ?? AppColors.blackColor,
      ),
      titleSpacing: titleSpacing ?? 6.w,
      scrolledUnderElevation: 0.5,
      title: customTitleWidget ??
          TextWidget(
            title ?? '',
            color: enablePrimaryBgColor ? AppColors.whiteColor : titleFontColor,
            textType: TextTypeConstants.custom,
            textOptions: TextOptions(
              fontSize: titleFontSize ?? 19.sp,
            ),
          ).padHorizontal(),
      actions: <Widget>[
        if (action.isNotEmpty) ...action,
        if (showProfileIcon) ...<Widget>[
          _profileView().padRight(right: 6.sp).onTap(() {
            // if (onProfileTap != null) {
            getIt<NavigationService>().pushNamed(RouteName.profileScreenRoute);
            // onProfileTap!();
            // }
          })
        ],
        if (showNotification) ...<Widget>[
          _notificationView().padHorizontal(horizontal: 6.sp).onTap(() {
            if (onNotificationTap != null) {
              onNotificationTap!();
            }
          })
        ],
      ],
      centerTitle: customTitleWidget != null ? isCenterTitle : isCenterTitle,
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(bottom == null ? appbarHeight.h : 80.h);
}

Widget _profileView({String? userName, double? radius, double? fontSize}) {
  return CircularCachedNetworkImage(
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwmG52pVI5JZfn04j9gdtsd8pAGbqjjLswg&s',
    fallBackString: 'R',
  );
}

Widget _notificationView({double? height}) {
  return SvgImageRenderWidget(
    svgImagePath: AssetSource.defaultAssetsSource.notification,
    height: height ?? 25.h,
  );
}
