import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/no_data_widget.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_service_model.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_service_item_widget.dart';
import 'package:gas_flutter/feature/health/domain/dao/health_care_detail_dao.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_detail_employee_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_detail_service_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/representative/representative_list_screen.dart';

class HealthServiceEmployeeListWidget extends StatefulWidget {
  final String healthId;
  const HealthServiceEmployeeListWidget({
    super.key,
    required this.healthId,
  });

  @override
  State<HealthServiceEmployeeListWidget> createState() =>
      _HealthServiceEmployeeListWidgetState();
}

class _HealthServiceEmployeeListWidgetState
    extends State<HealthServiceEmployeeListWidget> {
  @override
  void initState() {
    context.read<HealthDetailEmployeeListCubit>().fetchDetails(
          id: widget.healthId,
          isToRefresh: true,
        );

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthDetailEmployeeListCubit,
        AbsPaginationState<List<WardLevel>>>(
      builder: (context, state) {
        List<WardLevel> wardList = state.data ?? [];

        // sort by order
        wardList = wardList
          ..sort((a, b) {
            return a.designationOrder?.compareTo(b.designationOrder ?? 0) ?? 0;
          })
          ..sort(
            (a, b) {
              return a.designation?.order
                      ?.compareTo(b.designation?.order ?? 0) ??
                  0;
            },
          );
        return AbsPaginationView(
          data: state.data ?? [],
          onTapToRefresh: () {},
          onLoadMore: () {
            context.read<HealthDetailEmployeeListCubit>().fetchDetails(
                  id: widget.healthId,
                  isToRefresh: false,
                );
          },
          absNormalStatus: state.absNormalStatus,
          child: WardLevelListWidget(
            wardList: wardList,
            showDesignation: false,
            height: 140.h,
            groupByKey: (ward) => isEnglish
                ? (ward.designation?.name ?? ward.designation?.name ?? '')
                : ward.designation?.nameNe ?? '',
          ),
        );
      },
    );
  }
}
