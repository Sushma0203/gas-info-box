import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/error_view_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/department/presentation/screen/deparment_detail_screen.dart';
import 'package:gas_flutter/feature/health/domain/dao/health_care_dao.dart';
import 'package:gas_flutter/feature/health/domain/dao/health_care_detail_dao.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_detail_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/widget/health_service_detail_tabbar_widget.dart';
import 'package:gas_flutter/feature/health/presentation/widget/health_service_detail_tabview_widget.dart';

class HealthCareDetailScreenViewModel {
   final HealthCareDao healthCareInfo;
  final int healthId;
  final String title;
  HealthCareDetailScreenViewModel({ required this.healthCareInfo,required this.healthId,required this.title});
}

class HealthCareDetailScreen extends StatefulWidget {
  const HealthCareDetailScreen({super.key, required this.viewModel});
  final HealthCareDetailScreenViewModel viewModel;

  @override
  State<HealthCareDetailScreen> createState() => _HealthCareDetailScreenState();
}

class _HealthCareDetailScreenState extends State<HealthCareDetailScreen> {
  @override
  void initState() {
    super.initState();
    fetchHealthCareDetails();
  }

  void fetchHealthCareDetails() {
    context
        .read<HealthCareDetailCubit>()
        .fetchDetails(id: widget.viewModel.healthId.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppbarWidget(
        title: isEnglish ? widget.viewModel.title : widget.viewModel.title,
        titleFontColor: AppColors.primaryColor,
      ),
      body: BlocBuilder<HealthCareDetailCubit, AbsNormalState<HealthDetailDao>>(
        builder: (context, detailState) {
          if (detailState.absNormalStatus == AbsNormalStatus.loading) {
            return Center(child: CircularProgressIndicator());
          }

          if (detailState.absNormalStatus == AbsNormalStatus.error) {
            return ErrorViewWidget(
              onRetry: () => fetchHealthCareDetails(),
            );
          }

          final data = detailState.data;

          return CustomScrollView(
            slivers: [
              // ---------------- Sliver App Bar ----------------
                   SliverAppBar(
  expandedHeight: 200.h,
  actions: const [SizedBox()],
  automaticallyImplyLeading: false,
  flexibleSpace: FlexibleSpaceBar(
    background: BranchSummaryWidget(
      designation: '',
      logoUrl: widget.viewModel.healthCareInfo.logo ?? '--',
      slogan: '--',
      headName: isEnglish
          ? widget.viewModel.healthCareInfo.headnameEn ?? 'N/A'
          : widget.viewModel.healthCareInfo.headnameNe ?? 'N/A',
      contactNo: 'N/A',
      fax: '',
      headPhone: '',
    ),
  ),
),

              // ---------------- Tabbar ----------------
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    10.verticalSpace,
                    HealthServiceDetailTabbarWidget(),
                    20.verticalSpace,
                  ],
                ),
              ),

              // ---------------- Tabview ----------------
              SliverFillRemaining(
                child: HealthServiceDetailTabviewWidget(
                  healthId: widget.viewModel.healthId.toString(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
