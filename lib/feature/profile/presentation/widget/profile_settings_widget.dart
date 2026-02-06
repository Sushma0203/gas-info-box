import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/language_cubit.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/service/app_clear_service.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/profile/domain/dao/profile_content_model.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/account_deletion_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/language_change_modal_sheet_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/profile_content_item_widget.dart';

class ProfileSettingsWidget extends StatefulWidget {
  const ProfileSettingsWidget({super.key});

  @override
  State<ProfileSettingsWidget> createState() => _ProfileSettingsWidgetState();
}

class _ProfileSettingsWidgetState extends State<ProfileSettingsWidget> {
  List<ProfileContentModel> list = [
    // ProfileContentModel(
    //   title: 'मोबाइल / इमेल परिवर्तन गर्नुहोस्',
    //   asset: AssetSource.defaultAssetsSource.documentSvg,
    //   icon: Icons.change_circle,
    //   routeName: RouteName.updateMobileOrEmailScreen,
    // ),
    ProfileContentModel(
      title: 'भाषा परिवर्तन गर्नुहोस्',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.language,
    ),
    ProfileContentModel(
      title: 'लिङ्क गरिएका उपकरणहरू',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.devices,
      routeName: RouteName.linkedDevices,
    ),
    ProfileContentModel(
      title: 'खाता मेटाउनुहोस्',
      asset: AssetSource.defaultAssetsSource.deleteSvg,
      icon: Icons.devices,
    ),
    ProfileContentModel(
      title: 'लगआउट',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.logout,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          'सेटिङहरू',
          textType: TextTypeConstants.title,
        ),
        5.verticalSpace,
        ListViewWidget(
            items: list,
            itemBuilder: (item, index) {
              return ProfileContentItemWidget(
                icon: item.icon,
                asset: item.asset,
                title: item.title,
                onTap: () {
                  if (item.routeName != null) {
                    getIt<NavigationService>().pushNamed(
                      item.routeName!,
                    );
                  } else {
                    switch (item.title.toLowerCase()) {
                      case 'लगआउट':
                        showCustomDialog(
                          context: context,
                          title: "Are you sure?",
                          description:
                              "Do you really want to proceed to Logout?",
                          dialogType: DialogType.confirmation,
                          onConfirm: () {
                            AppClearService().clearAppData();
                          },
                          onCancel: () => print("Cancelled"),
                        );

                      case 'खाता मेटाउनुहोस्':
                        getIt<NavigationService>().pushNamed(
                          RouteName.authDeleteUserCheckPassScreen,
                        );
                      // showCustomDialog(
                      //   context: context,
                      //   title: "Are you sure?",
                      //   description:
                      //       "Do you really want to proceed to Delete Account?",
                      //   dialogType: DialogType.confirmation,
                      //   onConfirm: () {
                      //     context
                      //         .read<AccountDeletionCubit>()
                      //         .deleteAccount();
                      //   },
                      //   onCancel: () => print("Cancelled"),
                      // );
                      case 'भाषा परिवर्तन गर्नुहोस्':
                        showModalBottomSheet(
                            context: context,
                            builder: (context) =>
                                BlocBuilder<LanguageCubit, bool>(
                                  builder: (context, isEnglish) {
                                    return LanguageChangeModalSheetWidget(
                                      languages: [
                                        'English',
                                        'Nepali',
                                      ],
                                      selectedLanguage:
                                          isEnglish ? 'English' : 'Nepali',
                                      onLanguageSelected: (String value) {
                                        getIt<LanguageCubit>().toggleLanguage(
                                          isEnglish: value == 'English',
                                        );
                                      },
                                    );
                                  },
                                ));

                        break;
                      default:
                    }
                  }
                },
              );
            }),
      ],
    );
  }
}
