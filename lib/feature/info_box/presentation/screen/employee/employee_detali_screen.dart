import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_detail_cubit.dart';

class EmployeeDetailScreen extends StatefulWidget {
  final int id;
  const EmployeeDetailScreen({super.key, required this.id});

  @override
  State<EmployeeDetailScreen> createState() => _EmployeeDetailScreenState();
}

class _EmployeeDetailScreenState extends State<EmployeeDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<EmployeeDetailCubit>().fetchDetails(id: widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: 'Employee Detail'),
      body: BlocBuilder<EmployeeDetailCubit, AbsNormalState<EmployeeDao>>(
        builder: (context, state) {
          final EmployeeDao? dao = state.data;

          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {
              context.read<EmployeeDetailCubit>().fetchDetails(id: widget.id);
            },
            child: dao == null
                ? const Center(child: Text('No Data Found'))
                : SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Profile image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100.r),
                          child: NetworkImageCacheWidget(
                            imageUrl: dao.photoUploadPath ?? '',
                            height: 120.h,
                            width: 120.h,
                          ),
                        ),
                        SizedBox(height: 12.h),

                        // Name
                        TextWidget(
                          isEnglish
                              ? (dao.fullname ?? '')
                              : (dao.fullnameNe ?? ''),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 4.h),
                        // Designation
                        TextWidget(
                          isEnglish
                              ? (dao.designation?.nameEn ?? '')
                              : (dao.designation?.nameNe ?? ''),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}
