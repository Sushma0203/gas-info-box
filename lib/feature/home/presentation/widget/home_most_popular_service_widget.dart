import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/auth_required_dialog.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/cubit/tabbar_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/view_all_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/profile_info_bloc/profile_bloc.dart';
import 'package:gas_flutter/feature/home/constants/home_screen_constant.dart';
import 'package:gas_flutter/feature/home/presentation/widget/feature_in_dev_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/profile_complete_screen.dart';

class HomeMostPopularServiceWidget extends StatefulWidget {
  const HomeMostPopularServiceWidget({super.key});

  @override
  State<HomeMostPopularServiceWidget> createState() =>
      _HomeMostPopularServiceWidgetState();
}

class _HomeMostPopularServiceWidgetState
    extends State<HomeMostPopularServiceWidget> {
  List<HomeServiceItemDao> item = [
    HomeServiceItemDao(
      asset: AssetSource.defaultAssetsSource.healthSvg,
      title: 'स्वास्थ्य सेवा',
      description:
          'नगरपालिका अन्तर्गत प्रदान गरिने सम्पूर्ण स्वास्थ्य सेवाहरूको विवरण',
      routeName: RouteName.wadaPatraScreen,
    ),
    HomeServiceItemDao(
      asset: AssetSource.defaultAssetsSource.touristSvg,
      title: 'धार्मिक तथा पर्यटकीय स्थल',
      description: ' समग्र धार्मिक र पर्यटकीय स्थलहरूको विवरण ',
      routeName: RouteName.touristListScreen,
    ),
  ];

  List<HomeServiceItemDao> itemtwo = [
    HomeServiceItemDao(
      asset: AssetSource.defaultAssetsSource.wardSvg,
      routeName: RouteName.wadaPatraScreen,
      title: 'डिजिटल नागरिक वडापत्र',
      description: 'नगरपालिका सेवा जानकारी समेटिएको डिजिटल ',
    ),
    HomeServiceItemDao(
      asset: AssetSource.defaultAssetsSource.sifarishPng,
      title: 'इ-सिफारिस',
      description: 'अनलाइनमार्फत सजिलै प्राप्त गर्न मिल्ने सिफारिस सेवाहरू',
      routeName: RouteName.sifarishMainScreen,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ViewAllWidget(
          onTap: () {},
          title: 'डिजिटल सेवा',
          isToDisplayViewAll: false,
        ),
        10.verticalSpace,
        SizedBox(
          height: 180.h,
          child: ListViewWidget(
              physics: AlwaysScrollableScrollPhysics(),
              separatorWidget: 15.horizontalSpace,
              scrollDirection: Axis.horizontal,
              items: item,
              itemBuilder: (item, index) {
                return ShadowBorderContainer(
                  width: 0.45.sw,
                  borderRadius: 26.r,
                  child: Column(
                    children: [
                      4.verticalSpace,
                      ImageRendererWidget(
                        url: item.asset,
                      ),
                      8.verticalSpace,
                      TextWidget(
                        item.title ?? '',
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(
                            fontSize: 12.sp, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                        // maxLines: 2,
                        // overflow: TextOverflow.ellipsis,
                      ),
                      4.verticalSpace,
                      Expanded(
                        child: TextWidget(
                          item.description ?? '',
                          textType: TextTypeConstants.description,
                          textAlign: TextAlign.center,
                          // maxLines: 2,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ).onTap(() {
                  if (item.asset ==
                      AssetSource.defaultAssetsSource.sifarishPng) {
                    if (AppGlobalVarData.isAuthenticated) {
                      if (!(getIt<MyProfileCubit>()
                              .state
                              .myProfileState
                              .data
                              ?.hasKycVerified ??
                          false)) {
                        showCustomDialog(
                          context: context,
                          title: 'Kyc अद्यावधिक आवश्यक छ',
                          description:
                              'यो सुविधा पहुँच गर्न कृपया आफ्नो KYC अपडेट गर्नुहोस्।',
                          dialogType: DialogType.error,
                          onConfirm: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CompleteProfileScreen(),
                                ));
                          },
                          onCancel: () => print("Cancelled"),
                        );
                      } else {
                        getIt<NavigationService>().pushNamed(
                          item.routeName!,
                          arguments: item,
                        );
                      }
                    } else {
                      showAuthRequiredDialog(context: context);
                    }
                  } else if (item.title == 'स्वास्थ्य कार्ड ') {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return FeatureInDevWidget();
                        });
                  } else if (item.asset ==
                      AssetSource.defaultAssetsSource.touristSvg) {
                    getIt<BottomNavCubit>().updateBottomNavBar(
                        activeSlug: HomeScreenConstant.serviceScreenSlug,
                        currentIndex: 1);
                    getIt<TabbarCubit>().updateSlug('touristSlug');
                  } else if (item.asset ==
                      AssetSource.defaultAssetsSource.healthSvg) {
                    getIt<BottomNavCubit>().updateBottomNavBar(
                        activeSlug: HomeScreenConstant.serviceScreenSlug,
                        currentIndex: 1);
                    getIt<TabbarCubit>().updateSlug('healthSlug');
                  } else if (item.asset ==
                      AssetSource.defaultAssetsSource.wardSvg) {
                    getIt<NavigationService>().pushNamed(
                      item.routeName!,
                      arguments: item,
                    );
                  }
                });
              }),
        ),
        10.verticalSpace,
        SizedBox(
          height: 180.h,
          child: ListViewWidget(
              physics: AlwaysScrollableScrollPhysics(),
              separatorWidget: 15.horizontalSpace,
              scrollDirection: Axis.horizontal,
              items: itemtwo,
              itemBuilder: (item, index) {
                return ShadowBorderContainer(
                  width: 0.45.sw,
                  borderRadius: 26.r,
                  child: Column(
                    children: [
                      4.verticalSpace,
                      ImageRendererWidget(
                        url: item.asset,
                      ),
                      8.verticalSpace,
                      TextWidget(
                        item.title ?? '',
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(
                            fontSize: 12.sp, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                      4.verticalSpace,
                      Expanded(
                        child: TextWidget(
                          item.description ?? '',
                          textType: TextTypeConstants.description,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ).onTap(() {
                  if (item.asset ==
                      AssetSource.defaultAssetsSource.sifarishPng) {
                    if (AppGlobalVarData.isAuthenticated) {
                      if (!(getIt<MyProfileCubit>()
                              .state
                              .myProfileState
                              .data
                              ?.hasKycVerified ??
                          false)) {
                        showCustomDialog(
                          context: context,
                          title: 'Kyc अद्यावधिक आवश्यक छ',
                          description:
                              'यो सुविधा पहुँच गर्न कृपया आफ्नो KYC अपडेट गर्नुहोस्।',
                          dialogType: DialogType.error,
                          onConfirm: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CompleteProfileScreen(),
                                ));
                          },
                          onCancel: () => print("Cancelled"),
                        );
                      } else {
                        getIt<NavigationService>().pushNamed(
                          item.routeName!,
                          arguments: item,
                        );
                      }
                    } else {
                      showAuthRequiredDialog(context: context);
                    }
                  } else if (item.asset ==
                      AssetSource.defaultAssetsSource.touristSvg) {
                    getIt<BottomNavCubit>().updateBottomNavBar(
                        activeSlug: HomeScreenConstant.serviceScreenSlug,
                        currentIndex: 1);
                    getIt<TabbarCubit>().updateSlug('touristSlug');
                  } else if (item.asset ==
                      AssetSource.defaultAssetsSource.healthSvg) {
                    getIt<BottomNavCubit>().updateBottomNavBar(
                        activeSlug: HomeScreenConstant.serviceScreenSlug,
                        currentIndex: 1);
                    getIt<TabbarCubit>().updateSlug('healthSlug');
                  } else if (item.asset ==
                      AssetSource.defaultAssetsSource.wardSvg) {
                    getIt<NavigationService>().pushNamed(
                      item.routeName!,
                      arguments: item,
                    );
                  }
                });
              }),
        )
      ],
    );
  }
}
