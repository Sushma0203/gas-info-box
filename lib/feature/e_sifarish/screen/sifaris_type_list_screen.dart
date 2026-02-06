import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/error_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifaris_type_model.dart';
import '../bloc/sifaris_info/sifarish_info_bloc.dart';
import '../bloc/sifarish_type/sifaris_type_bloc.dart';
import '../model/sifaris_info_model.dart';
import '../model/sifarish_subtype_model.dart';
import '../widget/sifaris_type_view.dart';

class SifarisTypeListScreen extends StatefulWidget {
  @override
  _SifarisTypeListScreenState createState() => _SifarisTypeListScreenState();
}

class _SifarisTypeListScreenState extends State<SifarisTypeListScreen> {
  final ValueNotifier<SifarisInfoModel?> _selectedSifaris = ValueNotifier(null);
  @override
  void initState() {
    BlocProvider.of<SifarisTypeBloc>(context).add(FetchSifarishTypeEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.lightPrimaryColor.lightModeColor,
        appBar: AppbarWidget(
          enablePrimaryBgColor: true,
          // elevation: 0,
          // appbarHeight: 0.15.sh,
          // showBackButton: true,
          // showNotification: false,
          // customTitleWidget: Column(
          //   children: [
          //     Text("Sifaris Type"),
          //     Padding(
          //       padding: EdgeInsets.only(bottom: 8.h),
          //       child: CustomTextFormField(
          //         hintText: "Search Sifarish",
          //         suffix: Icon(Icons.search),
          //       ),
          //     )
          //   ],
          // ),

          title: 'सिफारिस प्रकार',
          foregroundColor: AppColors.whiteColor,
          showNotification: false,
          showSearch: true,
          // action: [
          //   Expanded(
          //     child: Padding(
          //       padding: EdgeInsets.symmetric(
          //         horizontal: 15.0.w,
          //         vertical: 2.h,
          //       ).copyWith(
          //         left: 50.w,
          //       ),
          //       child: BlocBuilder<SifarishInfoBloc, SifarishInfoState>(
          //         builder: (context, state) {
          //           List<SifarisInfoModel> filteredList =
          //               state.sifarisInfoModel;
          //           ValueNotifier<String> searchQueryNotifier =
          //               ValueNotifier<String>("");
          //           void filterList(String query) {
          //             if (query.isNotEmpty) {
          //               filteredList = state.sifarisInfoModel
          //                   .where((item) => item.nameEn!
          //                       .toLowerCase()
          //                       .contains(query.toLowerCase()))
          //                   .toList();
          //             } else {
          //               filteredList = List.from(state.sifarisInfoModel);
          //             }
          //             searchQueryNotifier.value = query;
          //           }

          //           return GestureDetector(
          //             onTap: () {
          //               showModalBottomSheet(
          //                   backgroundColor: Colors.transparent,
          //                   isScrollControlled: true,
          //                   context: context,
          //                   isDismissible: true,
          //                   builder: (context) {
          //                     return DraggableScrollableSheet(
          //                       maxChildSize: 0.96,
          //                       minChildSize: 0.5,
          //                       initialChildSize: 0.7,
          //                       builder: (context, scrollController) {
          //                         return Container(
          //                           decoration: BoxDecoration(
          //                               borderRadius: BorderRadius.only(
          //                                   topLeft: Radius.circular(16.r),
          //                                   topRight: Radius.circular(16.r)),
          //                               color: AppColors
          //                                   .whiteColor.lightModeColor),
          //                           child: Column(
          //                             children: [
          //                               20.verticalSpace,
          //                               Padding(
          //                                   padding: EdgeInsets.symmetric(
          //                                       horizontal: 20.w),
          //                                   child: TextFormField(
          //                                     onChanged: (val) {
          //                                       filterList(val);
          //                                     },
          //                                   )),
          //                               Expanded(
          //                                 child: ValueListenableBuilder(
          //                                   valueListenable:
          //                                       searchQueryNotifier,
          //                                   builder: (context, value, child) {
          //                                     return ListView.builder(
          //                                         controller:
          //                                             scrollController,
          //                                         itemCount:
          //                                             filteredList.length,
          //                                         itemBuilder:
          //                                             (context, index) {
          //                                           SifarisInfoModel model =
          //                                               filteredList[index];
          //                                           return Padding(
          //                                             padding: EdgeInsets
          //                                                 .symmetric(
          //                                                     horizontal:
          //                                                         5.w),
          //                                             child: ListTile(
          //                                               title: InkWell(
          //                                                 onTap: () {
          //                                                   getIt<NavigationService>()
          //                                                       .pop(true);
          //                                                   Navigator
          //                                                       .pushNamed(
          //                                                     context,
          //                                                     RouteName
          //                                                         .sifarisRegistrationScreen,
          //                                                     arguments:
          //                                                         SifarisSubtypeModel(
          //                                                       id: filteredList[
          //                                                               index]
          //                                                           .id,
          //                                                       chargeTypeId:
          //                                                           model
          //                                                               .chargeTypeId,
          //                                                       isCitizenshipRequired:
          //                                                           model
          //                                                               .isCitizenshipRequired,
          //                                                       isTaxcodeRequired:
          //                                                           model
          //                                                               .isTaxcodeRequired,
          //                                                       nameEn: model
          //                                                           .nameEn,
          //                                                       nameNp: model
          //                                                           .nameNp,
          //                                                       serviceTypeId:
          //                                                           model
          //                                                               .serviceTypeId,
          //                                                       status: model
          //                                                           .status,
          //                                                       sifarisChargeType:
          //                                                           model
          //                                                               .sifarisChargeType,
          //                                                     ),
          //                                                   );
          //                                                 },
          //                                                 child: Text(
          //                                                     filteredList[
          //                                                                 index]
          //                                                             .nameEn ??
          //                                                         ""),
          //                                               ),
          //                                             ),
          //                                           );
          //                                         });
          //                                   },
          //                                 ),
          //                               )
          //                               // SizedBox(
          //                               //   height: 0.6.sh,
          //                               //   child: SingleChildScrollView(
          //                               //     controller: scrollController,
          //                               //     child: Column(children: [
          //                               //       ...state.sifarisInfoModel
          //                               //           .map(
          //                               //               (e) => Text(e.nameEn ?? ''))
          //                               //           .toList(),
          //                               //     ]),
          //                               //   ),
          //                               // ),
          //                             ],
          //                           ),
          //                         );
          //                       },
          //                     );
          //                   });
          //             },
          //             child: Padding(
          //               padding: EdgeInsets.symmetric(horizontal: 5.w),
          //               child:
          //                   // CustomTextFormField(
          //                   //   height: 40.h,
          //                   //   readOnly: true,
          //                   //   enable: false,
          //                   //   hintText: "Search Sifarish",
          //                   //   suffix: Icon(Icons.search),
          //                   // ),
          //                   Container(
          //                 height: 40.h,
          //                 width: 1.sw,
          //                 decoration: BoxDecoration(
          //                   color: AppColors.whiteColor.lightModeColor,
          //                   border: Border.all(
          //                     color: AppColors.darkGreyColor.lightModeColor
          //                         .withAlpha(150),
          //                   ),
          //                   borderRadius: BorderRadius.circular(6.r),
          //                 ),
          //                 child: Padding(
          //                   padding: EdgeInsets.all(10.0),
          //                   child: Row(
          //                     mainAxisAlignment:
          //                         MainAxisAlignment.spaceBetween,
          //                     children: [
          //                       TextWidget(
          //                         "सिफारिश खोज्नुहोस्",
          //                       ),
          //                       Icon(
          //                         Icons.search,
          //                         color: AppColors
          //                             .darkGreyColor.lightModeColor
          //                             .withOpacity(0.5),
          //                       )
          //                     ],
          //                   ),
          //                 ),
          //               ),
          //             ),
          //           );
          //         },
          //       ),
          //     ),
          //   ),
          // ]),
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            BlocProvider.of<SifarisTypeBloc>(context)
              ..add(SifarisTypeLoadingEvent())
              ..add(FetchSifarishTypeEvent());
          },
          child: BlocBuilder<SifarisTypeBloc, SifarisTypeStateImp>(
            builder: (context, state) {
              return AbsPaginationView(
                data: state.sifarisTypeList.data ?? [],
                onLoadMore: () {},
                onTapToRefresh: () {
                  BlocProvider.of<SifarisTypeBloc>(context)
                    ..add(SifarisTypeLoadingEvent())
                    ..add(FetchSifarishTypeEvent());
                },
                absNormalStatus: state.sifarisTypeList.absNormalStatus,
                child: ScreenPadding(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: state.sifarisTypeList.data?.length,
                    itemBuilder: (context, index) {
                      return SifarisTypeView(
                        data: state.sifarisTypeList.data?[index] ??
                            SifarisTypeModel(),
                        sno: (index + 1).toString(),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
