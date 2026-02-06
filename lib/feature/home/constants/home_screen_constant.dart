import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/huge_icon_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:hugeicons/hugeicons.dart';

class BottomNavBarModel {
  final String title;
  final String slug;
  final String? darkModeImage;
  final String? lightModeImage;

  BottomNavBarModel({
    required this.title,
    required this.slug,
    this.darkModeImage,
    this.lightModeImage,
  });
}

class HomeScreenConstant {
  HomeScreenConstant._();

  static const String homeScreenSlug = RouteName.homeScreen;
  static const String newsNoticeScreenSlug = RouteName.newsAndNoticeScreen;

  static const String serviceScreenSlug = RouteName.serviceScreen;
  static const String notificationScreenSlug = RouteName.notification;
  static const String chatScreenSlug = RouteName.chatScreen;

  static List<String> get homeScreenSlugList => <String>[
        homeScreenSlug,
        serviceScreenSlug,
        newsNoticeScreenSlug,
        notificationScreenSlug,
        chatScreenSlug,
      ];

  static String getSlugByIndex(int index) => homeScreenSlugList[index];

  static int getIndexBySlug(String slug) => homeScreenSlugList.indexOf(slug);

  static BottomNavigationBarItem getNavBarBySlug({
    required BottomNavBarModel bottomNavBarModel,
  }) {
    switch (bottomNavBarModel.slug) {
      case homeScreenSlug:
        return BottomNavigationBarItem(
          icon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedHome01,
                color: AppColors.svgIconColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.homeSvg,
              ),
          activeIcon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedHome01,
                color: AppColors.whiteColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.homeSvg,
              ),
          label: bottomNavBarModel.title,
        );

      case serviceScreenSlug:
        return BottomNavigationBarItem(
          icon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedStoreManagement01,
                color: AppColors.svgIconColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.chatSvg,
              ),
          activeIcon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedStoreManagement01,
                color: AppColors.whiteColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.activeChatSvg,
              ),
          label: bottomNavBarModel.title,
        );

      case newsNoticeScreenSlug:
        return BottomNavigationBarItem(
          icon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedNews,
                color: AppColors.greyColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.newsSvg,
              ),
          activeIcon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedNews,
                color: AppColors.whiteColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.activeNewsSvg,
              ),
          label: bottomNavBarModel.title,
        );
      case notificationScreenSlug:
        return BottomNavigationBarItem(
          icon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedNotification01,
                color: AppColors.svgIconColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.notificationSvg,
              ),
          activeIcon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedNotification01,
                color: AppColors.whiteColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath:
                    AssetSource.bottomNavAssetsSource.activeNotificationSvg,
              ),
          label: bottomNavBarModel.title,
        );
      case chatScreenSlug:
      default:
        return BottomNavigationBarItem(
          icon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedBubbleChatUser,
                color: AppColors.svgIconColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.chatSvg,
              ),
          activeIcon: HugeIconWidget(
                icon: HugeIcons.strokeRoundedBubbleChatUser,
                color: AppColors.whiteColor.lightModeColor,
              ) ??
              SvgImageRenderWidget(
                svgImagePath: AssetSource.bottomNavAssetsSource.activeChatSvg,
              ),
          label: bottomNavBarModel.title,
        );
    }
  }

bool get _canShowChat {
  final type =
      getIt<MyProfileCubit>().state.myProfileState.data?.type;

  return AppGlobalVarData.isAuthenticated &&
      (type == 'Representative' || type == 'Employee');
}
static List<BottomNavigationBarItem> get navBarList {
  final profileType =
      getIt<MyProfileCubit>().state.myProfileState.data?.type;

  return <BottomNavigationBarItem>[
    getNavBarBySlug(
      bottomNavBarModel: BottomNavBarModel(
        title: l10.home,
        slug: homeScreenSlug,
      ),
    ),
    getNavBarBySlug(
      bottomNavBarModel: BottomNavBarModel(
        title: l10.service,
        slug: serviceScreenSlug,
      ),
    ),
    getNavBarBySlug(
      bottomNavBarModel: BottomNavBarModel(
        title: l10.news_notice,
        slug: newsNoticeScreenSlug,
      ),
    ),
    getNavBarBySlug(
      bottomNavBarModel: BottomNavBarModel(
        title: l10.notification,
        slug: notificationScreenSlug,
      ),
    ),

    /// ✅ CONDITIONAL ITEM
    if (AppGlobalVarData.isAuthenticated &&
        (profileType == 'Representative' ||
            profileType == 'Employee'))
      getNavBarBySlug(
        bottomNavBarModel: BottomNavBarModel(
          title: l10.chat,
          slug: chatScreenSlug,
        ),
      ),
  ];
}

  // static List<BottomNavigationBarItem> get navBarList =>
  
  
  //     <BottomNavigationBarItem>[
  //       getNavBarBySlug(
  //         bottomNavBarModel: BottomNavBarModel(
  //           title: l10.home,
  //           slug: homeScreenSlug,
  //         ),
  //       ),
  //       getNavBarBySlug(
  //         bottomNavBarModel: BottomNavBarModel(
  //           title: l10.service,
  //           slug: serviceScreenSlug,
  //         ),
  //       ),
  //       getNavBarBySlug(
  //         bottomNavBarModel: BottomNavBarModel(
  //           title: l10.news_notice,
  //           slug: newsNoticeScreenSlug,
  //         ),
  //       ),
  //       getNavBarBySlug(
  //         bottomNavBarModel: BottomNavBarModel(
  //           title: l10.notification,
  //           slug: notificationScreenSlug,
  //         ),
  //       ),


  //       if (_canShowChat)
  //           getNavBarBySlug(
  //             bottomNavBarModel: BottomNavBarModel(
  //               title: l10.chat,
  //               slug: chatScreenSlug,
  //             ),
  //           ),
        

  //     ];
}
