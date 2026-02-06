import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourise_category_dao.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourise_category_tabbar_widget.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourist_category_list_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/mixin/tourist_list_mixin.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/tourist_category_tabbar_widget.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/tourist_list_widget.dart';

class TouristListScreen extends StatefulWidget {
  final bool isToshowAppbar;
  const TouristListScreen({super.key, this.isToshowAppbar = true});

  @override
  State<TouristListScreen> createState() => _TouristListScreenState();
}

class _TouristListScreenState extends State<TouristListScreen>
    with TouristListMixin {
  @override
  void initState() {
    // TODO: implement initState
    getIt<TouristCategoryListCubit>().fetchTouriseCategories(
      isToRefresh: true,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: widget.isToshowAppbar
      //     ? AppbarWidget(
      //         title: 'धार्मिक स्थल',
      //       )
      //     : null,
      body: BlocBuilder<TouristCategoryListCubit,
          AbsNormalState<List<TouriseCategoryDao>>>(
        builder: (BuildContext context, state) {
          return AbsNormalView(
            loadingWidget: DefaultListShimmerWidget(),
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {
              getIt<TouristCategoryListCubit>().fetchTouriseCategories(
                isToRefresh: true,
              );
            },
            child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.8,
                crossAxisSpacing: 10.w,
                mainAxisSpacing: 10.h,
              ),
              shrinkWrap: true,
              itemCount: state.data?.length,
              itemBuilder: (context, index) {
                return HomeServiceItemWidget(
                  onTap: () {
                    // getIt<NavigationService>().pushNamed(
                    //   RouteName.tourist,
                    //   arguments: DepartmentServicesScreenArg(
                    //     name: list[index].nameEn,
                    //     deparmentId: list[index].id.toString(),
                    //   ),
                    // );
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TouristPlacesListWidget(
                            categoryId: state.data?[index].id ?? 0,
                            categoryName: state.data?[index].nameNe ?? '',
                          ),
                        ));
                  },
                  dao: HomeServiceItemDao.fromJson(
                    state.data?[index].toJson(),
                  ),
                );
              },
            ),
          );
        },
      ),
    );

    // NestedScrollView(
    //   headerSliverBuilder: (context, isInner) {
    //     return [
    //       SliverAppBar(
    //         pinned: true,
    //         primary: false,
    //         automaticallyImplyLeading: false,
    //         title: TouristCategoryTabbarWidget(),
    //       ),
    //     ];
    //   },
    //   body: TouristPlacesListWidget(),
    // );
  }
}
