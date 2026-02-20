import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/feature_in_dev_widget.dart';
import 'package:hugeicons/hugeicons.dart';

class WardInfoModel {
  String title;
  String assetName;
  String routes;
  String? description;

  dynamic icon;

  WardInfoModel({
    required this.title,
    required this.assetName,
    required this.routes,
    this.description,
    this.icon,
  });
}

class WardInfoView extends StatefulWidget {
  const WardInfoView({super.key});

  @override
  State<WardInfoView> createState() => _WardInfoViewState();
}

class _WardInfoViewState extends State<WardInfoView> {
  List<WardInfoModel> wardInfolist = [
    WardInfoModel(
      title: 'नगरपालिका जानकारी',
      assetName: '',
      icon: HugeIcons.strokeRoundedInformationSquare,
      routes: RouteName.palikaInfoScreen,
    ),
    WardInfoModel(
      title: 'सूचना',
      assetName: '',
      icon: HugeIcons.strokeRoundedNotificationSnooze02,
      routes: RouteName.noticeScreen,
    ),
    WardInfoModel(
      title: 'सुचना तथा समाचार',
      assetName: AssetSource.defaultAssetsSource.newsSvg,
      routes: RouteName.doitNewsScreen,
    ),
    WardInfoModel(
      title: l10.rules_and_regulation,
      assetName: AssetSource.wardInfoAssetSource.rulesPng,
      routes: RouteName.rulesAndRegulation,
    ),
    WardInfoModel(
      title: l10.important_places,
      assetName: AssetSource.wardInfoAssetSource.importantPlacePng,
      routes: RouteName.importantPlaces,
    ),
    WardInfoModel(
      title: l10.emergencyNum,
      assetName: AssetSource.wardInfoAssetSource.emergencyPng,
      routes: RouteName.emergencyNumberScreen,
    ),
    WardInfoModel(
      title: 'वार्ड',
      assetName: AssetSource.defaultAssetsSource.wardSvg,
      routes: RouteName.doitWardScreen,
    ),
    WardInfoModel(
      assetName: AssetSource.defaultAssetsSource.representativeSvg,
      title: l10.representatives,
      routes: RouteName.representiveListScreen,
    ),
    WardInfoModel(
      assetName: AssetSource.defaultAssetsSource.employeeSvg,
      title: l10.employee,
      routes: RouteName.employeeListScreen,
    ),
    WardInfoModel(
      assetName: AssetSource.defaultAssetsSource.healthSvg,
      title: 'स्वास्थ्य कार्ड',
      routes: RouteName.healthCareListScreen,
    ),
    WardInfoModel(
      assetName: AssetSource.defaultAssetsSource.educationSvg,
      title: 'शीक्षा',
      routes: RouteName.educationalListScreen,
    ),
    WardInfoModel(
      assetName: AssetSource.defaultAssetsSource.bdmsSvg,
      title: 'BDMS',
      routes: RouteName.scanListScreen,
    ),
    WardInfoModel(
      assetName: AssetSource.defaultAssetsSource.yojanaSvg,
      title: 'योजना प्रगति',
      routes: RouteName.yojanaListScreen,
    ),
    // WardInfoModel(
    //   assetName: AssetSource.defaultAssetsSource.weatherSvg,
    //   title: 'प्रकोप अलेर्ट',
    //   routes: RouteName.streamflowScreen,
    // ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.98,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
      ),
      shrinkWrap: true,
      itemCount: wardInfolist.length,
      itemBuilder: (context, index) {
        WardInfoModel model = wardInfolist[index];
        return _buildWardInfoItems(
            assetName: model.assetName,
            title: model.title,
            icon: model.icon,
            ontap: () {
              if (model.title == 'स्वास्थ्य कार्ड' || model.title == 'BDMS') {
                showDialog(
                    context: context,
                    builder: (context) => FeatureInDevWidget());
              } else if (model.routes != "") {
                getIt<NavigationService>().pushNamed(model.routes);
              } else {}
            });
      },
    );
  }

  Future<void> showKycUpdateDialog(BuildContext context) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        final cs = Theme.of(context).colorScheme;
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      cs.surface.withOpacity(0.95),
                      cs.surface.withOpacity(0.90),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: cs.primary.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: cs.primary.withOpacity(0.1),
                      child: Icon(Icons.verified_user,
                          color: cs.primary, size: 48),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "KYC Updated Successfully",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Your KYC details have been successfully updated.\n"
                      "Thank you for verifying your account.",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 14),
                      ),
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text("Okay, Got it"),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWardInfoItems(
      {required String assetName,
      required String title,
      dynamic icon,
      required Function() ontap}) {
    return InkWell(
      onTap: ontap,
      child: ShadowBorderContainer(
        borderRadius: 26.r,
        width: 0.35.sw,
        child: Column(
          children: [
            icon != null
                ? HugeIcon(
                    icon: icon,
                    size: 35.h,
                    color: AppColors.greyColor.lightModeColor,
                  )
                : assetName.endsWith(
                    '.svg',
                  )
                    ? SvgPicture.asset(
                        assetName,
                        height: 35.h,
                        width: 35.w,
                      )
                    : Image.asset(
                        assetName,
                        height: 35.h,
                        width: 35.w,
                      ),
            10.verticalSpace,
            Expanded(
              child: TextWidget(
                title,
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }

  getWarditemColor(String title) {
    // if (title == l10.wardNo) {
    //   return Color(0xFFA86060);
    // } else if (title == l10.palika_info) {
    //   return Color(0xFF6092A8);
    // } else if (title == l10.rules_and_regulation) {
    //   return Color(0xFF6660A8);
    // } else if (title == l10.representative) {
    //   return Color(0xFFC793B8);
    // } else if (title == l10.importantPlaces) {
    //   return Color(0xFF88A860);
    // } else if (title == l10.employee) {
    //   return Color(0xFF284F8A);
    // } else {
    return Color(0xFFA86060);
    // }
  }
}
