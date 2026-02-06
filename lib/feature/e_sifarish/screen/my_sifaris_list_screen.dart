import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/error_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/no_data_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/cubit/sifarish_status_tabbar_cubit.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/custom_rounded_container.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/filter_sifaris_bottom_sheet.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/sifarish_list_status_tabbar_widget.dart';
import '../bloc/filter_sifaris/filter_sifaris_bloc.dart';
import '../bloc/sifaris_info/sifarish_info_bloc.dart';
import '../bloc/sifarish_list/sifaris_list_bloc.dart';
import '../model/filter_sifaris_model.dart';
import '../model/my_sifaris_list_model.dart';
import '../widget/sifaris_list_view.dart';
import 'my_sifaris_count_view.dart';

class SifarishCountDataModel {
  final String title;
  final List<Color> gradientColor;
  final String asset;
  final String route;
  final List<MySifarisListModel> list;

  SifarishCountDataModel({
    required this.title,
    required this.gradientColor,
    required this.asset,
    this.route = RouteName.sifarisCountListScreen,
    required this.list,
  });
}

class MySifarisListScreen extends StatefulWidget {
  @override
  _MySifarisListScreenState createState() => _MySifarisListScreenState();
}

class _MySifarisListScreenState extends State<MySifarisListScreen> {
  final ValueNotifier<List<MySifarisListModel>> _paidList = ValueNotifier([]);
  final ValueNotifier<List<MySifarisListModel>> _pendingList =
      ValueNotifier([]);
  final ValueNotifier<List<MySifarisListModel>> _appliedSifarishList =
      ValueNotifier([]);
  final ValueNotifier<List<SifarishCountDataModel>> _sifarisCountDataList =
      ValueNotifier([]);

  @override
  void initState() {
    resetSifarishFilter();
    fetchSifarishInfo();
    super.initState();
  }

  void resetSifarishFilter() {
    getIt<FilterSifarisBloc>().add(ResetSifarishFilterEvent());
  }

  void fetchSifarishInfo() {
    getIt<SifarishInfoBloc>().add(FetchSifarishInfoEvent());
  }

  void checkFilterAndFetchSifarish(FilterSifarisModel? filterModel) {
    if (getIt<FilterSifarisBloc>().isFilterApplied && filterModel != null) {
      applyFilterSifaris(filterModel);
    } else {
      _fetchSifarish(context.read<SifarishStatusTabbarCubit>().state.slug);
    }
  }

  void applyFilterSifaris(FilterSifarisModel filterModel) {
    BlocProvider.of<SifarisListBloc>(context)
      ..add(LoadingEvent())
      ..add(ApplyFilterSifarisEvent(filterSifarisModel: filterModel));
  }

  fillSirafishCountDataList() {
    _sifarisCountDataList.value = [
      SifarishCountDataModel(
        title: 'Available Sifarish',
        asset: AssetSource.appIconPng,
        gradientColor: [
          Color(0xFFf5365c),
          Color(0xFFf56036),
        ],
        list: [],
      ),
      SifarishCountDataModel(
        title: 'सिफरिश लागू गरियो',
        asset: AssetSource.appIconPng,
        list: _appliedSifarishList.value,
        gradientColor: [
          Color(0xFFfb6340),
          Color(0xFFfbb140),
        ],
      ),
      SifarishCountDataModel(
        title: 'विचाराधीन सिफरिश',
        asset: AssetSource.appIconPng,
        list: _pendingList.value,
        gradientColor: [
          Color(0xFF11cdef),
          Color(0xFF1171ef),
        ],
      ),
      SifarishCountDataModel(
        title: 'विचाराधीन सिफरिश',
        asset: AssetSource.appIconPng,
        list: _pendingList.value,
        gradientColor: [
          Color(0xFF2dce89),
          Color(0xFF2dcecc),
        ],
      ),
    ];
  }

  void _fetchSifarish(String status) {
    BlocProvider.of<SifarisListBloc>(context)
      ..add(LoadingEvent())
      ..add(FetchSifarishEvent(
        status: status,
      ));
  }

  var statusColor = "";

  checkFilterIsAppliedAndFetch(FilterSifarisModel? filterModel, String status) {
    if (getIt<FilterSifarisBloc>().isFilterApplied && filterModel != null) {
      BlocProvider.of<SifarisListBloc>(context)
        ..add(LoadingEvent())
        ..add(
          ApplyFilterSifarisEvent(
            filterSifarisModel: filterModel,
          ),
        );
    } else {
      _fetchSifarish(status);
    }
  }

  @override
  Widget build(BuildContext context) {
    // for loading count data in for sifarish counts
    fillSirafishCountDataList();
    return Scaffold(
        appBar: AppbarWidget(
          title: 'सिफारिस',
        ),
        backgroundColor: AppColors.lightPrimaryColor.lightModeColor,
        floatingActionButton: FloatingActionButton.extended(
          label: Text('Apply'),
          onPressed: () {
            Navigator.pushNamed(
              context,
              RouteName.sifarisTypeListScreen,
            );
          },
        ),
        body: ScreenPadding(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              15.verticalSpace,
              SifarishListStatusTabBarWidget(
                onTap: (tabBarModel) {
                  checkFilterIsAppliedAndFetch(
                    getIt<FilterSifarisBloc>().state.filterModel,
                    tabBarModel?.slug ?? '',
                  );
                },
              ),
              10.verticalSpace,
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(30.r),
                        ),
                      ),
                      child: BlocConsumer<FilterSifarisBloc, FilterSifarisImp>(
                        listener: ((context, filterState) {
                          checkFilterIsAppliedAndFetch(
                            filterState.filterModel,
                            context
                                .read<SifarishStatusTabbarCubit>()
                                .state
                                .slug,
                          );
                        }),
                        builder: (context, filterState) {
                          return BlocConsumer<SifarisListBloc,
                              SifarisListStateImp>(
                            listener: (context, state) {
                              if (state.status == SifariStatus.success) {
                                _appliedSifarishList.value = state.sifarishList;
                                _paidList.value = _appliedSifarishList.value
                                    .where((element) =>
                                        element.paymentStatusId == 4)
                                    .toList();
                                _pendingList.value = _appliedSifarishList.value
                                    .where(
                                      (element) =>
                                          element.sifarishStatus == 1 ||
                                          element.sifarishStatus == 2 ||
                                          element.sifarishStatus == 3 ||
                                          element.sifarishStatus == 4,
                                    )
                                    .toList();
                              }
                            },
                            builder: (context, state) {
                              if (state.status == SifariStatus.success) {
                                if (state.sifarishList.isNotEmpty) {
                                  return RefreshIndicator(
                                    onRefresh: () async {
                                      checkFilterIsAppliedAndFetch(
                                        filterState.filterModel,
                                        context
                                            .read<SifarishStatusTabbarCubit>()
                                            .state
                                            .slug,
                                      );
                                    },
                                    child: SingleChildScrollView(
                                      physics: AlwaysScrollableScrollPhysics(),
                                      child: Column(
                                        children: [
                                          ListView.builder(
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount:
                                                state.sifarishList.length,
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              return SifarisListView(
                                                sno: (index + 1).toString(),
                                                data: state.sifarishList[index],
                                              );
                                            },
                                          ),
                                          50.verticalSpace,
                                        ],
                                      ),
                                    ),
                                  );
                                } else {
                                  return NoDataFoundWidget();
                                }
                              } else if (state.status == SifariStatus.failure)
                                // ignore: curly_braces_in_flow_control_structures
                                return ErrorViewWidget(
                                  onRetry: () {
                                    checkFilterIsAppliedAndFetch(
                                      filterState.filterModel,
                                      context
                                          .read<SifarishStatusTabbarCubit>()
                                          .state
                                          .slug,
                                    );
                                  },
                                );
                              else
                                // ignore: curly_braces_in_flow_control_structures
                                return Center(
                                    child: CircularProgressIndicator());
                            },
                          );
                        },
                      ),
                    ),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 15.w),
                    //   child: GridView.builder(
                    //     padding: EdgeInsets.zero,
                    //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    //       crossAxisCount: 2,
                    //       // mainAxisSpacing: 10.h,
                    //       childAspectRatio: 2.4,
                    //       crossAxisSpacing: 6.w,
                    //     ),
                    //     shrinkWrap: true,
                    //     physics: NeverScrollableScrollPhysics(),
                    //     itemCount: _sifarisCountDataList.value.length,
                    //     itemBuilder: (BuildContext context, int index) {
                    //       SifarishCountDataModel sifarisType =
                    //           _sifarisCountDataList.value[index];
                    //       return ValueListenableBuilder(
                    //         valueListenable: _paidList,
                    //         builder: (context, paid, _) {
                    //           return ValueListenableBuilder(
                    //             valueListenable: _pendingList,
                    //             builder: (context, pending, _) {
                    //               List<int> dataCount = [
                    //                 184,
                    //                 (paid.length + pending.length),
                    //                 pending.length,
                    //                 paid.length,
                    //               ];

                    //               List<List<MySifarisListModel>> list = [
                    //                 [],
                    //                 _appliedSifarishList.value,
                    //                 pending,
                    //                 paid,
                    //               ];

                    //               return InkWell(
                    //                 onTap: () {
                    //                   Navigator.pushNamed(
                    //                     context,
                    //                     index == 0
                    //                         ? RouteName.sifarisTypeListScreen
                    //                         : sifarisType.route,
                    //                     arguments: MySifarisCountModel(
                    //                       sifarishList: list[index],
                    //                       title: sifarisType.title,
                    //                     ),
                    //                   );
                    //                 },
                    //                 child: CustomRoundedContainer(
                    //                   keys: sifarisType.title,
                    //                   assetBackGradientColor:
                    //                       sifarisType.gradientColor,
                    //                   image: sifarisType.asset,
                    //                   value: dataCount[index].toString(),
                    //                 ),
                    //               );
                    //             },
                    //           );
                    //         },
                    //       );
                    //     },
                    //   ),
                    // )
                  ],
                ),
              )
            ],
          ),
        ));
  }

  Widget headerView(
    String? title,
  ) {
    return Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(getIt<NavigationService>().getNavigationContext())
            .padding
            .top,
      ),
      child: Container(
        height: kToolbarHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BackButton(),
            Expanded(
              child: Text(
                title ?? "",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17.sp,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24.h),
                      topLeft: Radius.circular(24.h),
                    )),
                    context: context,
                    builder: (BuildContext context) {
                      return BlocProvider(
                        create: (context) => SifarisListBloc(),
                        child: FilterSifarisBottomSheet(),
                      );
                    },
                  );
                },
                child: Image.asset(
                  AssetSource.appIconPng,
                  color: AppColors.whiteColor.lightModeColor,
                  height: 18.h,
                  width: 18.w,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
