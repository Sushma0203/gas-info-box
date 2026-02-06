import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/pusher_service/pusher_service.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

mixin GasInitialLoadMixin {
  void loadInitialData() async {
    // Gunaso

    WidgetsFlutterBinding.ensureInitialized();

    await PusherService().init();
    getIt<GunasoListCubit>().fetchGunasoList(
      isToRefresh: true,
    );
    getIt<MyProfileCubit>().fetchInfo();
    if (getIt<NavigationService>()
            .getNavigationContext()
            .read<RepresentativeListCubit>()
            .state
            .data ==
        null) {
      getIt<NavigationService>()
          .getNavigationContext()
          .read<RepresentativeListCubit>()
          .fetchRepresentatives(
            isToRefresh: true,
            isToFetchAll: true,
          );
    }
  }
}
