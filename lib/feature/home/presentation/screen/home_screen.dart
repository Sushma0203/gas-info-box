import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/pagination_ui/smart_pull_to_refresh.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field/cupertino_search_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/service/html_parser_service.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/auth_required_dialog.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/carousel_slider_widget.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_service_grid_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/widget/emergency_alert_service_grid_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/image_slider_model.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/slider_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/mixin/home_screen_mixin.dart';
import 'package:gas_flutter/feature/home/presentation/widget/public_service_summary_card.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_most_popular_service_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_popular_service_list_widget.dart';
import 'package:gas_flutter/feature/municipality_service/presentation/widget/munc_other_screen_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_state.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with HomeScreenMixin {
  final RefreshController refreshController = RefreshController();

  @override
  void initState() {
    callHomeApis();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: AppColors.primaryColor.lightModeColor, // status bar color
    ));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            getIt<NavigationService>().pushNamed(
              RouteName.saveNewsScreen,
            );
          },
          label: TextWidget(
            'समाचार थप्नुहोस्',
            color: AppColors.whiteColor,
          )).visible(
        getIt<MyProfileCubit>().state.myProfileState.data?.role ==
            AuthConstant.administrator,
      ),
      backgroundColor:
          getColorByTheme(context: context, colorClass: AppColors.whiteColor),
      body: SmartPullToRefresh(
        onRefresh: () {
          callHomeApis();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// AppBar Section
              Container(
                  decoration: BoxDecoration(
                    color: getColorByTheme(
                      context: context,
                      colorClass: AppColors.primaryColor,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30.r),
                      bottomRight: Radius.circular(30.r),
                    ),
                  ),
                  child: ScreenPadding(
                    child: Column(
                      children: [
                        40.verticalSpace,
                        Row(
                          children: [
                            BlocBuilder<MyProfileCubit, MyProfileState>(
                              builder: (context, state) {
                                return CircularCachedNetworkImage(
                                  imageUrl: state
                                          .myProfileState.data?.imagePath ??
                                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXRqoZG_6ccmI8VKwHyBiJj0ki7zVtzJP1qA&s',
                                );
                              },
                            ).onTap(() {
                              if (AppGlobalVarData.isAuthenticated) {
                                getIt<NavigationService>().pushNamed(
                                  RouteName.profileScreenRoute,
                                );
                              } else {
                                showAuthRequiredDialog(context: context);
                              }
                            }),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  l10.municipality_name,
                                  color: AppColors.whiteColor,
                                  textType: TextTypeConstants.title,
                                ),
                                SizedBox(height: 6),
                                TextWidget(
                                  l10.address,
                                  color: AppColors.whiteColor,
                                  textType: TextTypeConstants.subTitle,
                                ),
                              ],
                            ),
                            // Spacer(),
                            // IconButton(
                            //   onPressed: () {
                            //     getIt<NavigationService>().pushNamed(
                            //       RouteName.palikaInfoScreen,
                            //     );
                            //   },
                            //   icon: Icon(
                            //     Icons.info,
                            //     color: AppColors.whiteColor.lightModeColor,
                            //     size: 30.sp,
                            //   ),
                            // )
                          ],
                        ),
                        10.verticalSpace,

                        /// Search Field Section
                        CupertinoSearchFieldWidget(),
                        20.verticalSpace,

                        /// Popular Services Section
                        HomePopularServiceListWidget().padBottom(bottom: 25.h),

                        10.verticalSpace,
                      ],
                    ),
                  )),

              /// Main Content Section
              ///
              ///

              Container(
                decoration: BoxDecoration(
                  color: getColorByTheme(
                    context: context,
                    colorClass: AppColors.primaryColor,
                  ).withAlpha(10),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                ),
                child: ScreenPadding(
                  child: Column(
                    children: [
                      if (AppGlobalVarData.isAuthenticated) ...{
                        10.verticalSpace,
                        PublicServiceSummaryCard(),
                      },
                      BlocBuilder<ImageSliderCubit,
                          AbsNormalState<List<SliderModel>>>(
                        builder: (context, state) {
                          return AbsNormalView(
                            absNormalStatus: state.absNormalStatus,
                            onTapToRefresh: () {
                              getIt<ImageSliderCubit>()
                                  .fetchSlider(isToRefresh: true);
                            },
                            loadingWidget: ShimmerWidget(
                              shimmerType: ShimmerType.basicCard,
                            ),
                            isToEnablePullToRefresh: false,
                            child: CarouselSliderWidget(
                              sliderImageList: state.data
                                      ?.map((e) => CarouselSliderDao(
                                            imageUrl:
                                                HtmlParserService.parseImage(
                                                        e.link ?? '') ??
                                                    '',
                                          ))
                                      .toList() ??
                                  [],
                            ),
                          );
                        },
                      ),
                      10.verticalSpace,
                      HomeMostPopularServiceWidget(),
                      25.verticalSpace,
                      DepartmentServiceGridWidget(),
                      10.verticalSpace,
                      EmergencyAlertServiceGridWidget(),
                      25.verticalSpace,
                      MuncOtherScreenWidget(),
                      10.verticalSpace,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
