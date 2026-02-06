import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/light_divider_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_cam_gallery_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_state.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/profile_complete_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/about_us_content_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/complete_profile_button_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/profile_my_content_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/profile_settings_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    fetchProfileInfo();
    super.initState();
  }

  void fetchProfileInfo() {
    getIt<MyProfileCubit>().fetchInfo();
    getIt<MyProfileCubit>().fetchKycProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'प्रोफाइल',
      ),
      body: BlocBuilder<MyProfileCubit, MyProfileState>(
        builder: (context, state) {
          final MyProfileDao? dao = state.myProfileState.data;

          return AbsNormalView(
            absNormalStatus: state.myProfileState.absNormalStatus,
            onTapToRefresh: () {
              fetchProfileInfo();
            },
            loadingWidget: ListItemShimmer(),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // InkWell(
                  //   onTap: () {
                  //     getIt<NavigationService>()
                  //         .pushNamed(RouteName.updateMobileOrEmailScreen);
                  //   },
                  //   child: Container(
                  //     color: Colors.red,
                  //     height: 100,
                  //     width: 100,
                  //   ),
                  // ),
                  // Profile Picture
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 40.r,

                            backgroundImage: NetworkImage(
                              dao?.imagePath ??
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXRqoZG_6ccmI8VKwHyBiJj0ki7zVtzJP1qA&s',
                            ), // Replace with user image
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: CircleAvatar(
                              radius: 11.r,
                              backgroundColor: getColorByTheme(
                                context: context,
                                colorClass: AppColors.primaryColor,
                              ),
                              child: SvgImageRenderWidget(
                                svgImagePath:
                                    AssetSource.defaultAssetsSource.editSvg,
                                svgColor: AppColors.whiteColor,
                              ).center(),
                            ),
                          ),
                        ],
                      ).onTap(() {
                        showModalBottomSheet(
                            context: context,
                            builder: (context) {
                              return ImagePickerCamGalleryWidget();
                            });
                      }),
                      20.horizontalSpace,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            !isEnglish
                                ? dao?.fullnameNe ?? dao?.fullname ?? '--'
                                : dao?.fullname ?? '--',
                            textType: TextTypeConstants.title,
                          ),
                          5.verticalSpace,
                          TextWidget(
                            dao?.mobileNo ?? '--',
                            textType: TextTypeConstants.subTitle,
                          ),
                          TextWidget(
                            dao?.address ?? '--',
                            textType: TextTypeConstants.subTitle,
                          ),
                        ],
                      ),
                      Spacer(),
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          width: 60.w,
                          height: 30.h,
                          padding: EdgeInsets.all(5.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              color: getColorByTheme(
                                context: context,
                                colorClass: AppColors.primaryColor,
                              ),
                              border: Border.all(
                                color: getColorByTheme(
                                  context: context,
                                  colorClass: AppColors.primaryColor,
                                ),
                              )),
                          child: TextWidget(
                            'Edit',
                            color: AppColors.whiteColor,
                            textAlign: TextAlign.center,
                          ),
                        ).onTap(() {
                          log('Edit Profile');
                          getIt<NavigationService>().pushNamed(
                            RouteName.profileEditScreenRoute,
                          );
                        }),
                      ),
                    ],
                  ),
                  10.verticalSpace,

                  PremiumIncompleteProfileCTA(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CompleteProfileScreen(
                              isFromCompleteProfile: true,
                            ),
                          ));
                    },
                  ).visible(!(dao?.hasKycVerified ?? false)),
                   Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.verified_user, color: Colors.green, size: 32),
                        SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "KYC Approved",
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Your profile verification is complete",
                              style: TextStyle(
                                color: Colors.green.shade700,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  )

                  .visible((dao?.hasKycVerified ?? false)),

                  20.verticalSpace,
                  // profile content
                  ProfileMyContentWidget(),
                  LightDividerWidget(),
                  5.verticalSpace,
                  // About us

                  AboutUsContentWidget(),
                  LightDividerWidget(),

                  5.verticalSpace,

                  // Settings
                  ProfileSettingsWidget(),
                ],
              ),
            ),
          );
        },
      ).padAll(),
    );
  }
}
