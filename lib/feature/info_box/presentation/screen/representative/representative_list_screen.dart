import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/tabbar_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/divider_line_text_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/employee_card_widget.dart';
import 'package:collection/collection.dart';

class RepresentativeListScreen extends StatefulWidget {
  const RepresentativeListScreen({super.key});

  @override
  State<RepresentativeListScreen> createState() =>
      RepresentativeListScreenState();
}

class RepresentativeListScreenState extends State<RepresentativeListScreen> {
  @override
  void initState() {
    fetchRepresentative(isRefresh: true);

    super.initState();
  }

  void fetchRepresentative({bool isRefresh = false}) {
    context.read<RepresentativeListCubit>().fetchRepresentatives(
          isToRefresh: isRefresh,
          isToFetchAll: true,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'प्रतिनिधि',
      ),
      body:
          BlocBuilder<RepresentativeListCubit, AbsNormalState<RepresentiveDao>>(
        builder: (context, state) {
          // ✅ group using groupBy from collection package
          // final grouped = groupBy<RepresentiveDao, String>(
          //   state.data. ?? [],
          //   (emp) => emp.electedDesignation?.nameEn ?? '',
          // );

          // final sortedKeys = grouped.keys.toList()
          //   ..sort((a, b) {
          //     if (b == "Mayor" || b == "Deputy Mayor") return 1;
          //     if (a == "Mayor" || a == "Deputy Mayor") return -1;
          //     return a.compareTo(b);
          //   });

          final List<PalikaLevel> palikaList = state.data?.palikaLevel ?? [];

          final List<WardLevel> wardList = state.data?.wardLevel ?? [];

// tabbar and its view

          return DefaultTabController(
            length: 2,
            child: Column(
              children: [
                CustomTabBar(
                  tabs: [
                    Tab(text: 'पालिका तह'),
                    Tab(text: 'वडा तह'),
                  ],
                ),
                10.verticalSpace,
                Expanded(
                  child: TabBarView(
                    children: [
                      PalikaLevelListWidget(
                        isForRepresentiveList: true,
                        palikaList: palikaList,
                      ),
                      WardLevelListWidget(
                        wardList: wardList,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );

          // final groupedSorted = Map<String, List<RepresentiveDao>>.fromEntries(
          //   sortedKeys.map((key) => MapEntry(key, grouped[key]!)),
          // );

          // return AbsPaginationView(
          //     absNormalStatus: state.absNormalStatus,
          //     loadingWidget: ShimmerWidget(
          //       shimmerType: ShimmerType.basicListItem,
          //     ),
          //     data: state.data ?? [],
          //     onTapToRefresh: () {
          //       fetchRepresentative(isRefresh: true);
          //     },
          //     onLoadMore: () {
          //       fetchRepresentative();
          //     },
          //     child: Column(
          //       children: groupedSorted.entries.map((entry) {
          //         final String branchName = entry.key;
          //         final List<RepresentiveDao> representative = entry.value;

          //         return ScreenPadding(
          //           child: Column(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               TextWidget(
          //                 branchName,
          //                 textType: TextTypeConstants.heading,
          //               ),
          //               5.verticalSpace,
          //               ListViewWidget<RepresentiveDao>(
          //                 items: representative ?? [],
          //                 itemBuilder: (item, count) {
          //                   return EmployeeCard(
          //                     name: item.name ?? '',
          //                     designation:
          //                         item.electedDesignation?.nameEn ?? '',
          //                     branch: item.entityType ?? '',
          //                     phone: item.mobile ?? '',
          //                     imageUrl: item.photoUploadPath,
          //                   ).onTap(() {
          //                     // getIt<NavigationService>().pushNamed(
          //                     //   RouteName.representiveDetailScreen,
          //                     //   arguments: item.id,
          //                     // );
          //                   });
          //                 },
          //               ),
          //               15.verticalSpace,
          //             ],
          //           ),
          //         );
          //       }).toList(),
          //     ));
        },
      ),
    );
  }
}

class PalikaLevelListWidget extends StatelessWidget {
  final List<PalikaLevel> palikaList;

  final bool isForRepresentiveList;
  final bool showDesignation;
  const PalikaLevelListWidget({
    super.key,
    required this.palikaList,
    this.isForRepresentiveList = false,
    this.showDesignation = true,
  });

  @override
  Widget build(BuildContext context) {
    // Group by designation
    final Map<String, List<PalikaLevel>> grouped = isForRepresentiveList
        ? groupBy<PalikaLevel, String>(
            palikaList,
            (emp) => isEnglish
                ? emp.designation?.name ?? ''
                : emp.designation?.nameNe ?? '',
          )
        : groupBy<PalikaLevel, String>(
            palikaList,
            (emp) => isEnglish
                ? emp.branchHeadDao?.name ?? ''
                : emp.branchHeadDao?.nameNe ?? '',
          );
    final keys = grouped.keys.toList();
    List<String> firstTwoKeys = [];
    List<String> remainingKeys = [];
    if (!isForRepresentiveList) {
      remainingKeys = keys.toList();
    } else {
      firstTwoKeys = keys.take(2).toList();
      remainingKeys = keys.skip(2).toList();
    }

    return ListView(
      children: [
        // Display the first two keys in a horizontal row
        if (firstTwoKeys.isNotEmpty && isForRepresentiveList)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: firstTwoKeys.map((key) {
              final List<PalikaLevel> employees = grouped[key] ?? [];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ScreenPadding(
                    child: TextWidget(
                      key,
                      textType: TextTypeConstants.heading,
                    ),
                  ),
                  10.verticalSpace,
                  EmployeeCardWidget(
                    showDesignation: showDesignation,
                    isFromEmployee: !isForRepresentiveList,
                    designation: isEnglish
                        ? employees.firstOrNull?.designation?.name
                        : employees.firstOrNull?.designation?.nameNe ?? '',
                    mobileNumber: employees.firstOrNull?.mobile ?? '',
                    name: isEnglish
                        ? employees.firstOrNull?.nameNe ?? ''
                        : employees.firstOrNull?.nameNe ?? '',
                    imageUrl: employees.firstOrNull?.photoUploadPath ?? '',
                  )
                ],
              );
            }).toList(),
          ),
        // Display the remaining keys in a vertical list
        10.verticalSpace,
        ...remainingKeys.map((key) {
          final List<PalikaLevel> employees = grouped[key] ?? [];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DividerLineTextWidget(
                color: AppColors.primaryColor,
                text: key,
              ),
              10.verticalSpace,
              ScreenPadding(
                child: SizedBox(
                  height: !isForRepresentiveList ? 140.h : 180.h,
                  child: ListViewWidget<PalikaLevel>(
                    items: employees,
                    physics: AlwaysScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (item, index) {
                      return EmployeeCardWidget(
                        showDesignation: showDesignation,
                        isFromEmployee: !isForRepresentiveList,
                        designation: (isEnglish
                            ? item.designation?.name ?? ''
                            : item.designation?.nameNe ?? ''),
                        mobileNumber: item.mobile ?? '',
                        name: isEnglish ? item.name : item.nameNe ?? '',
                        imageUrl: item.photoUploadPath,
                      ).onTap(() {
                        getIt<NavigationService>().pushNamed(
                          RouteName.representiveDetailScreen,
                          arguments: item.id,
                        );
                      });
                    },
                  ),
                ),
              ),
              15.verticalSpace,
            ],
          );
        }),
      ],
    );
  }
}

class WardLevelListWidget extends StatelessWidget {
  final List<WardLevel> wardList;
  final double? height;
  final String Function(WardLevel)? groupByKey;
  final bool showDesignation;
  const WardLevelListWidget({
    super.key,
    required this.wardList,
    this.groupByKey,
    this.height,
    this.showDesignation = true,
  });

  @override
  Widget build(BuildContext context) {
    // Group by custom key if provided, else by wardNo
    final Map<String, List<WardLevel>> grouped = groupBy<WardLevel, String>(
      wardList,
      groupByKey ?? ((emp) => emp.wardNo.toString()),
    );
    final Map<String, List<WardLevel>> sortedGrouped;
    if (groupByKey != null) {
      sortedGrouped = Map.fromEntries(grouped.entries.toList());
    } else {
      sortedGrouped = Map.fromEntries(
        grouped.entries.toList()
          ..sort((a, b) => int.parse(a.key).compareTo(int.parse(b.key))),
      );
    }

    return ListView(
      children: sortedGrouped.entries.map((entry) {
        final String designation = entry.key;
        final List<WardLevel> employees = entry.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.verticalSpace,
            DividerLineTextWidget(
              color: AppColors.primaryColor,
              text: groupByKey != null ? designation : 'वडा नं. $designation',
            ),
            10.verticalSpace,
            SizedBox(
              height: height ?? 130.h,
              child: ListViewWidget<WardLevel>(
                items: employees,
                physics: const AlwaysScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (item, index) {
                  return EmployeeCardWidget(
                    isFromEmployee: false,
                    showDesignation: showDesignation,
                    designation: isEnglish
                        ? item.designation?.name ?? ''
                        : item.designation?.nameNe ?? '',
                    mobileNumber: item.mobile ?? '',
                    name: isEnglish ? item.name ?? '' : item.nameNe ?? '',
                    imageUrl: item.photoUploadPath,
                  ).onTap(() {
                    // getIt<NavigationService>().pushNamed(
                    //   RouteName.representiveDetailScreen,
                    //   arguments: item.id,
                    // );
                  });
                },
              ),
            ),
            15.verticalSpace,
          ],
        );
      }).toList(),
    );
  }
}
