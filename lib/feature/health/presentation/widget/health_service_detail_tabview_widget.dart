import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/feature/health/constant/health_constants.dart';
import 'package:gas_flutter/feature/health/domain/dao/health_care_detail_dao.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_detail_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_service_detail_tabbar_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/widget/health_service_employee_list_widget.dart';
import 'package:gas_flutter/feature/health/presentation/widget/health_service_service_list_widget.dart';

class HealthServiceDetailTabviewWidget extends StatefulWidget {
  final String healthId;
  const HealthServiceDetailTabviewWidget({super.key, required this.healthId});

  @override
  State<HealthServiceDetailTabviewWidget> createState() =>
      _HealthServiceDetailTabviewWidgetState();
}

class _HealthServiceDetailTabviewWidgetState
    extends State<HealthServiceDetailTabviewWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthCareDetailCubit, AbsNormalState<HealthDetailDao>>(
      builder: (context, detailState) {
        return BlocBuilder<HealthServiceDetailTabbarCubit, String>(
          builder: (context, state) {
            return _buildWidget(state, dao: detailState.data);
          },
        );
      },
    );
  }

  Widget _buildWidget(
    String slug, {
    HealthDetailDao? dao,
  }) {
    switch (slug) {
      case HealthConstants.employeeSlug:
        return HealthServiceEmployeeListWidget(
          healthId: widget.healthId,
        );

      case HealthConstants.serviceSlug:
        return HealthServiceServiceListWidget(
          healthId: widget.healthId,
        );

      default:
        return SizedBox();
    }
  }
}
