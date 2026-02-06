import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_list_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/my_emergency_list_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/public_service_summary_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/slider_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';

mixin HomeScreenMixin {
  void callHomeApis() {
    getIt<NavigationService>()
        .getNavigationContext()
        .read<RepresentativeListCubit>()
        .fetchRepresentatives(
          isToRefresh: true,
          isToFetchAll: true,
        );
    if (getIt<ImageSliderCubit>().state.data?.isEmpty ?? true) {
      getIt<ImageSliderCubit>().fetchSlider(isToRefresh: true);
    }

    if (getIt<DeparmentListCubit>().state.data?.isEmpty ?? true) {
      getIt<DeparmentListCubit>().fetchDeparments(isToRefresh: true);
    }

    if (getIt<GunasoListCubit>().state.data?.isEmpty ?? true) {
      getIt<GunasoListCubit>().fetchGunasoList(
        isToRefresh: true,
      );
    }

    if (getIt<MyEmergencyListCubit>().state.data?.isEmpty ?? true) {
      getIt<MyEmergencyListCubit>().fetchEmergencyAlertList(
        isToRefresh: true,
      );
    }
    getIt<PublicServiceSummaryCubit>().fetchPublicServiceSummary();
  }
}
