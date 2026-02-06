import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/chat/domain/dao/get_all_conversation_model.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_state.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/emegency_alert_dao.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_request_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/widget/gunaso_home_widget.dart';
import 'package:gas_flutter/feature/home/constants/home_screen_constant.dart';
import 'package:gas_flutter/feature/home/presentation/widget/feature_in_dev_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePopularServiceListWidget extends StatefulWidget {
  const HomePopularServiceListWidget({super.key});

  @override
  State<HomePopularServiceListWidget> createState() =>
      _HomePopularServiceListWidgetState();
}

class _HomePopularServiceListWidgetState
    extends State<HomePopularServiceListWidget> {
  List<HomeServiceItemDao> serviceList = [
    HomeServiceItemDao(
      asset: AssetSource.emergenecyAlert.complaints,
      title: 'Guanso',
      description: 'नगर विकासका लागि तपाईंको सल्लाह र योजना पठाउनुहोस',
      routeName: RouteName.gunasoRequestScreen,
    ),
    HomeServiceItemDao(
      asset: AssetSource.appIconPng,
      title: 'Hello Mayor',
      routeName: RouteName.gunasoRequestScreen,
      description: 'नगर विकासका लागि तपाईंको सल्लाह र योजना पठाउनुहोस',
    ),
    HomeServiceItemDao(
      asset: AssetSource.appIconPng,
      title: 'Test',
      routeName: RouteName.gunasoRequestScreen,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140.h,
      child:
          BlocBuilder<RepresentativeListCubit, AbsNormalState<RepresentiveDao>>(
        buildWhen: (previous, current) =>
            previous.absNormalStatus != current.absNormalStatus,
        builder: (context, state) {
          final List<PalikaLevel> representativeList = state.data?.palikaLevel
                  ?.where((e) =>
                      e.designation?.nameNe == 'नगर उप प्रमुख' ||
                      e.designation?.nameNe == 'नगर प्रमुख')
                  .toList() ??
              [];

          serviceList = [
            ...representativeList.map(
              (e) => HomeServiceItemDao(
                description:
                    'नगर विकासका लागि तपाईंको सल्लाह र योजना पठाउनुहोस',
                asset: e.photoUploadPath,
                title: !isEnglish
                    ? e.designation?.nameNe ?? ''
                    : e.designation?.name ?? '',
                representiveDao: e,
              ),
            ),
            HomeServiceItemDao(
              asset: AssetSource.emergenecyAlert.complaints,
              title: l10.complaint,
              description: 'नगर विकासका लागि तपाईंको गुनासो पठाउनुहोस',
              routeName: RouteName.gunasoRequestScreen,
            ),
          ];
          // sort by

          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {},
            data: state.data?.palikaLevel ?? [],
            isToEnablePullToRefresh: false,
            loadingWidget: DefaultGridShimmerWidget(
              crossAxisCount: 3,
              itemCount: 3,
            ),
            child: ListViewWidget(
              items: serviceList,
              separatorWidget: 10.horizontalSpace,
              scrollDirection: Axis.horizontal,
              itemBuilder: (item, index) {
                return GunasoHomeWidget(
                  dao: item,
                  onTap: () {
                    if (item.title != l10.complaint) {
                      showMayorContactSheet(
                        context,
                        dao: item.representiveDao,
                      );
                      return;
                    } else {
                      getIt<NavigationService>().pushNamed(
                        item.routeName ?? RouteName.gunasoRequestScreen,
                        arguments: GunanoRequestScreenArg(
                          emergencyDao: EmergencyDao(),
                        ),
                      );
                    }
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

void showMayorContactSheet(
  BuildContext context, {
  PalikaLevel? dao,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Pull bar
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          20.verticalSpace,

          CircularCachedNetworkImage(
            imageUrl: dao?.photoUploadPath ?? '',
            size: 80.r,
          ),
          16.verticalSpace,

          // Name & Title
          TextWidget(!isEnglish ? dao?.nameNe ?? '' : dao?.name ?? '',
              textType: TextTypeConstants.custom,
              color: AppColors.primaryColor,
              textOptions: TextOptions(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              )),
          2.verticalSpace,
          TextWidget(
            '${isEnglish ? dao?.designation?.name : dao?.designation?.nameNe}, ${l10.municipality_name}',
            textType: TextTypeConstants.custom,
            textOptions: TextOptions(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Call Button
              InkWell(
                onTap: () {
                  launchUrl(
                    Uri.parse('tel:${dao?.mobile}'),
                    mode: LaunchMode.externalApplication,
                  );
                },
                borderRadius: BorderRadius.circular(40),
                child: Container(
                  width: 50.h,
                  height: 50.w,
                  decoration: BoxDecoration(
                    color: Colors.green[400],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.call, color: Colors.white, size: 28.sp),
                ),
              ),
              SizedBox(width: 36),
              // Email Button
              InkWell(
                onTap: () {
                  if (dao?.email != null && dao!.email!.isNotEmpty) {
                    launchUrl(
                      Uri.parse('mailto:${dao.email}'),
                      mode: LaunchMode.externalApplication,
                    );
                  }
                },
                borderRadius: BorderRadius.circular(40),
                child: Container(
                  width: 50.h,
                  height: 50.w,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[300],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.email_outlined,
                      color: Colors.white, size: 28.sp),
                ),
              ),
              SizedBox(width: 36),
              // Chat Button
              BlocConsumer<GetAllConversationBloc, GetAllConversationState>(
                listenWhen: (previous, current) =>
                    previous.startConversation.absNormalStatus !=
                    current.startConversation.absNormalStatus,
                listener: (context, state) {
                  if (state.startConversation.absNormalStatus ==
                      AbsNormalStatus.success) {
                    getIt<NavigationService>().pushReplacementNamed(
                        RouteName.chatMessageScreen,
                        arguments: ChatHomeConversationItemModel(
                            id: state.startConversation.data));
                    getIt<GetAllConversationBloc>()
                        .add(ResetStartConversationStatusEvent());
                  }
                },
                buildWhen: (previous, current) =>
                    previous.startConversation.absNormalStatus !=
                    current.startConversation.absNormalStatus,
                builder: (context, state) {
                  return state.startConversation.absNormalStatus ==
                          AbsNormalStatus.loading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : InkWell(
                          onTap: () {
                            getIt<BottomNavCubit>().updateBottomNavBar(
                              activeSlug: HomeScreenConstant.chatScreenSlug,
                              currentIndex: 4,
                            );
                            getIt<GetAllConversationBloc>().add(
                                StartConversationEvent(
                                    receiverId: dao?.userId ?? -1));
                          },
                          borderRadius: BorderRadius.circular(40),
                          child: Container(
                            width: 50.h,
                            height: 50.w,
                            decoration: BoxDecoration(
                              color: Colors.lightBlue[300],
                              shape: BoxShape.circle,
                            ),
                            child: Icon(CupertinoIcons.chat_bubble,
                                color: Colors.white, size: 28.sp),
                          ),
                        );
                },
              ).visible(
                dao?.userId != getCurrentUserId && getLoggedInUserRole != 'user',
              ),
            ],
          ),
          // SizedBox(height: 24),

          // // Contact Info Section
          // Container(
          //   padding: EdgeInsets.all(16),
          //   decoration: BoxDecoration(
          //     color: Colors.grey[100],
          //     borderRadius: BorderRadius.circular(16),
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.black.withOpacity(0.03),
          //         blurRadius: 10,
          //         offset: Offset(0, 4),
          //       ),
          //     ],
          //   ),
          //   child: Column(
          //     children: [
          //       Row(
          //         children: [
          //           Icon(Icons.phone, color: Colors.green[700]),
          //           SizedBox(width: 10),
          //           TextWidget(
          //             dao?.mobile ?? '',
          //             textType: TextTypeConstants.normal,
          //           ),
          //         ],
          //       ),
          //       12.verticalSpace,
          //       Row(
          //         children: [
          //           Icon(Icons.email_outlined, color: Colors.deepPurple),
          //           10.horizontalSpace,
          //           Expanded(
          //             child: TextWidget(
          //               dao?.email ?? '',
          //               textType: TextTypeConstants.normal,
          //             ),
          //           ),
          //         ],
          //       ),
          //     ],
          //   ),
          // ),

          10.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ShadowBorderContainer(
                  bgColor: Color(0xFFE8F5F2),
                  child: Column(
                    children: [
                      Image.asset(
                        AssetSource.defaultAssetsSource.planningPng,
                        height: 50.h,
                        width: 50.w,
                      ),
                      10.verticalSpace,
                      TextWidget(
                        'योजना प्रस्ताव गर्नुहोस',
                        textType: TextTypeConstants.custom,
                        color: AppColors.primaryColor,
                        textOptions: TextOptions(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ).padAll(value: 14.r),
                ).onTap(() {
                  getIt<NavigationService>().pushReplacementNamed(
                    RouteName.planningRequestScreen,
                  );
                }),
              ),
              15.horizontalSpace,
              Expanded(
                child: ShadowBorderContainer(
                  bgColor: Color(0xFFE8F5F2),
                  child: Column(
                    children: [
                      Image.asset(
                        AssetSource.defaultAssetsSource.suggestionPng,
                        height: 50.h,
                        width: 50.w,
                      ),
                      10.verticalSpace,
                      TextWidget(
                        'सुझाव पठाउनुहोस्',
                        // 'सल्लाह सुझाव पठाउनुहोस',
                        textType: TextTypeConstants.custom,
                        color: AppColors.primaryColor,
                        textOptions: TextOptions(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ).padAll(value: 14.r),
                ).onTap(() {
                  getIt<NavigationService>().pushReplacementNamed(
                    RouteName.suggestionRequestScreen,
                  );
                }),
              ),
            ],
          ),
          // 15.verticalSpace,
          // Action Buttons
          // Row(
          //   children: [
          //     Expanded(
          //       child: ElevatedButton.icon(
          //         onPressed: () {
          //           launchUrl(
          //             Uri.parse('tel:${dao?.mobile}'),
          //             mode: LaunchMode.externalApplication,
          //           ).then((value) {
          //             if (value) {
          //               // Handle successful call launch
          //             } else {
          //               // Handle failed call launch
          //             }
          //           });
          //           // launch call
          //         },
          //         icon: Icon(
          //           Icons.call,
          //           color: AppColors.whiteColor.lightModeColor,
          //         ),
          //         label: TextWidget(
          //           "Call",
          //           color: AppColors.whiteColor,
          //         ),
          //         style: ElevatedButton.styleFrom(
          //           backgroundColor: Colors.green[600],
          //           foregroundColor: Colors.white,
          //           padding: EdgeInsets.symmetric(vertical: 14),
          //           shape: StadiumBorder(),
          //           elevation: 2,
          //         ),
          //       ),
          //     ),
          //     SizedBox(width: 16),
          //     Expanded(
          //       child: ElevatedButton.icon(
          //         onPressed: () {
          //           getIt<BottomNavCubit>().updateBottomNavBar(
          //               currentIndex: 4,
          //               activeSlug: HomeScreenConstant.chatScreenSlug);

          //           getIt<NavigationService>().pop(true); // chat screen
          //         },
          //         icon: Icon(
          //           Icons.chat_bubble_outline,
          //           color: AppColors.whiteColor.lightModeColor,
          //         ),
          //         label: TextWidget(
          //           "Chat",
          //           color: AppColors.whiteColor,
          //         ),
          //         style: ElevatedButton.styleFrom(
          //           backgroundColor: Colors.blue[600],
          //           foregroundColor: Colors.white,
          //           padding: EdgeInsets.symmetric(vertical: 14),
          //           shape: StadiumBorder(),
          //           elevation: 2,
          //         ),
          //       ),
          //     ),
          //   ],
          // ),

          const SizedBox(height: 24),
        ],
      ),
    ),
  );
}

// void showMayorContactSheet(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.white,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//     ),
//     builder: (_) {
//       return Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             SizedBox(height: 20),
//             CircleAvatar(
//               radius: 40,
//               backgroundImage: NetworkImage(
//                 'https://yourcdn.com/mayor.jpg', // Replace with actual image
//               ),
//             ),
//             SizedBox(height: 12),
//             Text(
//               'Dipak Kumar Risal',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//             Text(
//               'Mayor, Gokarneshwor Municipality',
//               style: TextStyle(color: Colors.grey[600], fontSize: 14),
//             ),
//             SizedBox(height: 16),
//             Divider(thickness: 1, color: Colors.grey[300]),
//             ListTile(
//               leading: Icon(Icons.phone, color: Colors.blue),
//               title: Text('9867084454'),
//               onTap: () {
//                 // Launch call
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.email, color: Colors.deepPurple),
//               title: Text('dipak@gokarneshwor.gov.np'),
//               onTap: () {
//                 // Email logic
//               },
//             ),
//             SizedBox(height: 10),
//             Divider(thickness: 1, color: Colors.grey[300]),
//             SizedBox(height: 14),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton.icon(
//                   onPressed: () {
//                     // call
//                   },
//                   icon: Icon(Icons.phone),
//                   label: Text("Call"),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green[600],
//                     foregroundColor: Colors.white,
//                     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 4,
//                   ),
//                 ),
//                 ElevatedButton.icon(
//                   onPressed: () {
//                     // chat
//                   },
//                   icon: Icon(Icons.chat_bubble_outline),
//                   label: Text("Chat"),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue[600],
//                     foregroundColor: Colors.white,
//                     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 4,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//           ],
//         ),
//       );
//     },
//   );
// }
