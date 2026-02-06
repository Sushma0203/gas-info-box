import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/common/presentation/cubit/tabbar_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_services_list_widget.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_service_grid_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/widget/emergency_alert_service_list_widget.dart';
import 'package:gas_flutter/feature/health/presentation/widget/health_services_list_widget.dart';
import 'package:gas_flutter/feature/municipality_service/constants/municipality_service_constants.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/screen/tourist_list_screen.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/tourist_list_widget.dart';

class MuncServiceTabviewWidget extends StatefulWidget {
  const MuncServiceTabviewWidget({super.key});

  @override
  State<MuncServiceTabviewWidget> createState() =>
      _MuncServiceTabviewWidgetState();
}

class _MuncServiceTabviewWidgetState extends State<MuncServiceTabviewWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabbarCubit, String>(
      builder: (context, state) {
        return _buildWidget(state);
      },
    );
  }

  Widget _buildWidget(String slug) {
    switch (slug) {
      case MunicipalityServiceConstants.departmentSlug:
        return DepartmentServiceGridWidget(
          viewType: ViewType.grid,
          showViewAll: false,
        );

      case MunicipalityServiceConstants.emergencyAlertSlug:
        return EmergencyAlertServiceListWidget(
          viewType: ViewType.grid,
        );

      case MunicipalityServiceConstants.touristSlug:
        return TouristListScreen();

      case MunicipalityServiceConstants.healthSlug:
        return HealthServicesListWidget();

      default:
        return SizedBox();
    }
  }
}
