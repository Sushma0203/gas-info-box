import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/tabbar_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/widget/health_services_list_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/representative/representative_list_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/employee_card_widget.dart';

class HealthCareListScreen extends StatefulWidget {
  const HealthCareListScreen({super.key});

  @override
  State<HealthCareListScreen> createState() => HealthCareListScreenState();
}

class HealthCareListScreenState extends State<HealthCareListScreen> {
  @override
  void initState() {
    fetchHealthCare(isRefresh: true);

    super.initState();
  }

  void fetchHealthCare({bool isRefresh = false}) {
    context.read<HealthCareListCubit>().fetchList(
          isToRefresh: isRefresh,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'स्वास्थ्य संस्था',
      ),
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            child: HealthServicesListWidget(),
          ),
        ],
      ),

    );
  }
}
