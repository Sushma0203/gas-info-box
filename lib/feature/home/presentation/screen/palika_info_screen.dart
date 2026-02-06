// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
// import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
// import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
// import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
// import 'package:gas_flutter/core/constants/app_colors.dart';
// import 'package:gas_flutter/core/di/di_injectable.dart';
// import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
// import 'package:gas_flutter/feature/info_box/domain/dao/palika_info_dao.dart';
// import 'package:gas_flutter/feature/info_box/presentation/cubit/palika_info_cubit.dart';

// class MunicipalityInfoScreen extends StatefulWidget {
//   const MunicipalityInfoScreen({super.key});

//   @override
//   State<MunicipalityInfoScreen> createState() => _MunicipalityInfoScreenState();
// }

// class _MunicipalityInfoScreenState extends State<MunicipalityInfoScreen> {
//   @override
//   void initState() {
//     getIt<PalikaInfoCubit>().fetchInfo();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppbarWidget(title: "महानगरपालिका परिचय"),
//       body: BlocBuilder<PalikaInfoCubit, AbsNormalState<PalikaInfoDao>>(
//         builder: (context, state) {
//           final data = state.data;
//           return ListView(
//             padding: EdgeInsets.all(16),
//             children: [
//               // 📸 Top Image
//               ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                   child: ImageRendererWidget(
//                     url: data?.leftLogo,
//                     height: 180.h,
//                   )),
//               16.verticalSpace,
//               // 📄 परिचय
//               _buildExpansionTile(
//                 title: "${isEnglish ? data?.name : data?.nameNe}काे परिचय",
//                 content: isEnglish
//                     ? data?.description ?? 'No description available'
//                     : data?.descriptionNe ?? 'विवरण छैन',
//               ),

//               // ☎ सम्पर्क
//               _buildExpansionTile(
//                 title:
//                     "${isEnglish ? data?.name : data?.nameNe} सम्पर्क नम्बरहरू",
//                 contentWidget: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _infoRow("फोन:", data?.phone),
//                     _infoRow("माेबाइल:", data?.mobile),
//                     _infoRow("इमेल:", data?.email),
//                     _infoRow("वेबसाइट:", data?.website),
//                   ],
//                 ),
//               ),

//               // 📍 भूगोल
//               _buildExpansionTile(
//                 title: "भौगोलिक अवस्थिति",
//                 content: "भौगोलिक विवरण यहाँ राख्नुस्...",
//               ),

//               // 🏢 वडा कार्यालयहरू
//               _buildExpansionTile(
//                 title: "वडा कार्यालयहरू",
//                 content: "वडा विवरण यहाँ राख्नुस्...",
//               ),

//               SizedBox(height: 12),
//               // 🔗 धर्मिक स्थान / पर्यटकीय स्थान
//               Center(
//                 child: TextWidget(
//                   "धार्मिक स्थल / पर्यटकीय स्थल",
//                   color: AppColors.primaryColor,
//                   textType: TextTypeConstants.title,
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildExpansionTile({
//     required String title,
//     String? content,
//     Widget? contentWidget,
//   }) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       child: ExpansionTile(
//         title: TextWidget(
//           title,
//           textType: TextTypeConstants.heading,
//           color: AppColors.primaryColor,
//         ),
//         childrenPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//         children: [
//           if (content != null)
//             TextWidget(
//               content,
//               textType: TextTypeConstants.normal,
//             ),
//           if (contentWidget != null) contentWidget,
//         ],
//       ),
//     );
//   }

//   Widget _infoRow(String label, String? value) {
//     if (value == null || value.isEmpty) return SizedBox.shrink();
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           TextWidget("$label ", textType: TextTypeConstants.normal),
//           Expanded(
//             child: TextWidget(
//               value,
//               textType: TextTypeConstants.custom,
//               textOptions: TextOptions(fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/carousel_slider_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/description_see_more_widget.dart';
import 'package:gas_flutter/feature/home/presentation/screen/ward_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/palika_info_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/palika_info_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/employee_card_widget.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/video_player_widget.dart';

class MunicipalityInfoScreen extends StatefulWidget {
  const MunicipalityInfoScreen({super.key});

  @override
  State<MunicipalityInfoScreen> createState() => _MunicipalityInfoScreenState();
}

class _MunicipalityInfoScreenState extends State<MunicipalityInfoScreen> {
  @override
  void initState() {
    getIt<PalikaInfoCubit>().fetchInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: "नगर परिचय"),
      body: BlocBuilder<PalikaInfoCubit, AbsNormalState<PalikaInfoDao>>(
        builder: (context, state) {
          final data = state.data;
          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {
              getIt<PalikaInfoCubit>().fetchInfo();
            },
            data: [state.data],
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              children: [
                // 🖼 Logo Banner
                if (state.data?.videos?.isNotEmpty ?? false) ...{
                  VideoCarouselPlayer(
                    videoUrls: [
                      ...(state.data?.videos
                              ?.map((video) => video.videoUrl ?? '')
                              .toList() ??
                          []),
                    ],
                  ),
                  10.verticalSpace,
                },

                CarouselSliderWidget(
                  isToCenter: true,
                  height: 140.h,
                  viewPortionFraction: 0.95,
                  sliderImageList: data?.imageList
                          ?.map(
                            (e) => CarouselSliderDao(
                              imageUrl: e.imageUrl ?? '',
                            ),
                          )
                          .toList() ??
                      [],
                ).padAll(),
                10.verticalSpace,
                DescriptionSeeMoreWidget(
                        descrip: isEnglish
                            ? (data?.description ?? data?.descriptionNe ?? '')
                            : '',
                        stringLength: 150)
                    .visible(data?.description != null),

                if (data?.slogan != null) ...{
                  Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextWidget(
                        '💡 ${data?.slogan?.english ?? data?.slogan?.nepali ?? 'No slogan available'}',
                      )),
                },

                // 📖 परिचय
                _buildExpansionTile(
                  title: "${isEnglish ? data?.name : data?.nameNe}काे परिचय",
                  icon: Icons.info_outline,
                  content: isEnglish
                      ? data?.description ?? 'No description available'
                      : data?.descriptionNe ?? 'विवरण छैन',
                ),

                // ☎ सम्पर्क नम्बरहरू
                _buildExpansionTile(
                  title:
                      "${isEnglish ? data?.name : data?.nameNe} सम्पर्क नम्बरहरू",
                  icon: Icons.phone,
                  contentWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _infoRow(Icons.call, "फोन", data?.phone),
                      _infoRow(Icons.smartphone, "माेबाइल", data?.mobile),
                      _infoRow(Icons.email, "इमेल", data?.email),
                      _infoRow(Icons.language, "वेबसाइट", data?.website),
                    ],
                  ),
                ),

                // 📍 भौगोलिक अवस्थिति
                _buildExpansionTile(
                  title: "भौगोलिक अवस्थिति",
                  icon: Icons.map,
                  content: isEnglish
                      ? data?.landAreaDescriptionEn ??
                          'No description available'
                      : data?.landAreaDescriptionNe ?? 'विवरण छैन',
                ),
                // 🏢 वडा कार्यालयहरू
                _buildExpansionTile(
                  title: "वडा कार्यालयहरू",
                  icon: Icons.apartment,
                  contentWidget: data?.wardCount == null || data!.wardCount == 0
                      ? TextWidget(
                          "वडा विवरण उपलब्ध छैन।",
                          textType: TextTypeConstants.normal,
                        )
                      : Column(
                          children: List.generate(
                            data.wardCount ?? 0,
                            (index) => Container(
                              margin: EdgeInsets.symmetric(vertical: 6),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColors.primaryColor.lightModeColor
                                    .withOpacity(0.08),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: AppColors.primaryColor.lightModeColor
                                      .withOpacity(0.18),
                                ),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundColor:
                                        AppColors.primaryColor.lightModeColor,
                                    child: Text(
                                      "${index + 1}",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.sp,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: TextWidget(
                                      "वडा कार्यालय ${index + 1}",
                                      textType: TextTypeConstants.normal,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ).onTap(() {
                              getIt<NavigationService>()
                                  .pushNamed(RouteName.wardDetailScreen,
                                      arguments: WardDetailScreenArg(
                                        id: index + 1,
                                        wardNo: index + 1,
                                        name: '${index + 1}',
                                      ));
                            }),
                          ),
                        ),
                ),

                6.verticalSpace,

                ShadowBorderContainer(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      EmployeeCardWidget(
                        imageSize: 50.h,
                        imageUrl: data?.spokePerson?.photoUploadPath ?? '',
                        designation: 'नगर प्रवक्ता',
                        isFromEmployee: true,
                        mobileNumber:
                            data?.spokePerson?.phoneNumber ?? data?.mobile,
                        name: data?.spokePerson?.fullnameNe,
                        showDesignation: true,
                      ),
                      20.horizontalSpace,
                      EmployeeCardWidget(
                        imageSize: 50.h,
                        imageUrl: data?.infoOfficer?.photoUploadPath ?? '',
                        designation: 'सूचना अधिकारी',
                        isFromEmployee: true,
                        mobileNumber: data?.infoOfficer?.phoneNumber,
                        name: data?.infoOfficer?.fullnameNe,
                        showDesignation: true,
                      ),
                    ],
                  ),
                ),
                10.verticalSpace,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOfficialPersons() {
    return Row(
      children: [
        ImageRendererWidget(),
      ],
    );
  }

  Widget _buildExpansionTile({
    required String title,
    required IconData icon,
    String? content,
    Widget? contentWidget,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.lightModeColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: EdgeInsets.zero,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          collapsedShape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: Colors.transparent,
          collapsedBackgroundColor: AppColors.primaryColor.lightModeColor,
          leading: Icon(icon, color: AppColors.whiteColor.lightModeColor),
          iconColor: AppColors.whiteColor.lightModeColor,
          collapsedIconColor: AppColors.whiteColor.lightModeColor,
          title: TextWidget(
            title,
            textType: TextTypeConstants.title,
            color: AppColors.whiteColor,
          ),
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.whiteColor.lightModeColor,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(12),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (content != null)
                    TextWidget(
                      content,
                      textType: TextTypeConstants.normal,
                    ),
                  if (contentWidget != null) contentWidget,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String? value) {
    if (value == null || value.isEmpty) return SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.primaryColor.lightModeColor),
          SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                    color: AppColors.blackColor.lightModeColor,
                    fontSize: 14.sp),
                children: [
                  TextSpan(
                    text: "$label: ",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  TextSpan(
                    text: value,
                    style: TextStyle(fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
