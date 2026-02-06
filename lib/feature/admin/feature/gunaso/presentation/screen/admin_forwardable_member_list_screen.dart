import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field/search_text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/domain/dao/gunaso_forward_member_dao.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_management_user_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_list_cubit.dart';

class AdminForwardableMemberListScreen extends StatefulWidget {
  const AdminForwardableMemberListScreen({super.key});

  @override
  State<AdminForwardableMemberListScreen> createState() =>
      _AdminForwardableMemberListScreenState();
}

class _AdminForwardableMemberListScreenState
    extends State<AdminForwardableMemberListScreen> {
  @override
  void initState() {
    context.read<GunasoManagementUserListCubit>().fetchEmployee(
          isToRefresh: true,
        );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            title: TextWidget(
              'Forward Member List',
              textType: TextTypeConstants.custom,
              textOptions: TextOptions(
                fontSize: 19.sp,
              ),
            ),
            pinned: true,
            floating: true,
          ),
          //search

          SliverToBoxAdapter(
            child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SearchTextFieldWidget(
                  onChanged: (value) {
                    context.read<EmployeeListCubit>().fetchEmployee(
                          isToRefresh: true,
                        );
                  },
                )),
          ),
          //list
          BlocBuilder<GunasoManagementUserListCubit,
                  AbsPaginationState<List<GunasoUserDao>>>(
              builder: (context, state) {
            return SliverFillRemaining(
              child: AbsPaginationView(
                absNormalStatus: state.absNormalStatus,
                data: state.data ?? [],
                onTapToRefresh: () {
                  context.read<GunasoManagementUserListCubit>().fetchEmployee(
                        isToRefresh: true,
                      );
                },
                onLoadMore: () {
                  context.read<GunasoManagementUserListCubit>().fetchEmployee();
                },
                child: ListView.builder(
                  itemCount: state.data?.length ?? 0,
                  itemBuilder: (BuildContext context, int index) {
                    return AuthorListTileWidget(
                      authorListTileModel: AuthorListTileModel(
                          authorDecorationConfig: AuthorDecorationConfig(
                            isBorderRequired: true,
                          ),
                          titleConfig: AuthorTitleConfig(
                              title: state.data?[index].name ?? '',
                              titleFontSize: 18.sp),
                          descConfig: AuthorTitleConfig(
                            title: state.data?[index].mobileNo ?? '',
                            suffixWidget: TextWidget(
                              state.data?[index].userType == 'emp'
                                  ? ('Employee').toUpperCase()
                                  : state.data?[index].userType == 'admin'
                                      ? ('Admin').toUpperCase()
                                      : ('User').toUpperCase(),
                              textType: TextTypeConstants.custom,
                              color: AppColors.blackColor,
                              textOptions: TextOptions(
                                  fontSize: 14.sp, fontWeight: FontWeight.w600),
                            ),
                          )),
                    ).padAll().onTap(() {
                      getIt<NavigationService>().pop(
                        state.data?[index],
                      );
                    });
                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
