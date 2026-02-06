import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/profile/domain/dao/profile_content_model.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/my_all_profile_data_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/profile_content_item_widget.dart';

class ProfileMyContentWidget extends StatefulWidget {
  const ProfileMyContentWidget({super.key});

  @override
  State<ProfileMyContentWidget> createState() => _ProfileMyContentWidgetState();
}

class _ProfileMyContentWidgetState extends State<ProfileMyContentWidget> {
  List<ProfileContentModel> list = [
    // ProfileContentModel(
    //   title: 'मोबाइल / इमेल परिवर्तन गर्नुहोस्',
    //   asset: AssetSource.defaultAssetsSource.documentSvg,
    //   icon: Icons.password,
    //   routeName: RouteName.updateMobileOrEmailScreen,
    // ),

    ProfileContentModel(
      title: 'पासवर्ड परिवर्तन गर्नुहोस्',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.password,
      routeName: RouteName.changePassword,
    ),
    ProfileContentModel(
      title: 'वेबसाइट जानकारी',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.web,
      routeName: RouteName.websiteInfo,
    ),
    ProfileContentModel(
      title: 'मेरो प्रोफाइल',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.person,
      routeName: RouteName.profileEditScreenRoute,
    ),
    // ProfileContentModel(
    //   title: 'मेरो प्रोफाइल 22',
    //   asset: AssetSource.defaultAssetsSource.documentSvg,
    //   icon: Icons.person,
    //   routeName: RouteName.profileEditScreenRoute,
    // ),
  ];

  @override
  void initState() {
    if (getIt<MyProfileCubit>().state.myProfileState.data?.hasKycVerified ??
        false) {
      list.insert(
        0,
        ProfileContentModel(
          title: 'तपाईंको केवाईसी प्रोफाइल',
          asset: AssetSource.defaultAssetsSource.documentSvg,
          icon: Icons.password,
          routeName: RouteName.kycUpdateProfile,
        ),
      );
      setState(() {});
    }

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          'मेरो सामग्री',
          textType: TextTypeConstants.title,
        ),
        5.verticalSpace,
        ListViewWidget(
            items: list,
            itemBuilder: (item, index) {
              return ProfileContentItemWidget(
                asset: item.asset,
                icon: item.icon,
                title: item.title,
                onTap: () {
                  if (item.title == 'मेरो प्रोफाइल 22') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ProfileDetailsPage(
                                  data: ProfileData(
                                    fullName: 'Aayush Ali',
                                    phone: '+977-9812345678',
                                    dob: DateTime(1998, 7, 15),
                                    permAddr: 'Ward No. 5, New Road',
                                    permCity: 'Kathmandu',
                                    permZip: '44600',
                                    sameAsPerm: false,
                                    tempAddr: 'Temporary Street, Lalitpur',
                                    tempCity: 'Lalitpur',
                                    tempZip: '44700',
                                    citizenshipFrontPath:
                                        '/storage/emulated/0/Download/front.jpg',
                                    citizenshipBackPath:
                                        '/storage/emulated/0/Download/back.jpg',
                                  ),
                                )));
                  } else if (item.routeName != null) {
                    getIt<NavigationService>().pushNamed(
                      item.routeName!,
                    );
                  }
                },
              );
            }),
      ],
    );
  }
}
