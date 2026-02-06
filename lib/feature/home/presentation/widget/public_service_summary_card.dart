import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/public_service_summary_model.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/public_service_summary_cubit.dart';

class PublicServiceSummaryCard extends StatefulWidget {
  const PublicServiceSummaryCard({super.key});

  @override
  State<PublicServiceSummaryCard> createState() =>
      _PublicServiceSummaryCardState();
}

class _PublicServiceSummaryCardState extends State<PublicServiceSummaryCard> {
  @override
  void initState() {
    super.initState();
    getIt<PublicServiceSummaryCubit>().fetchPublicServiceSummary();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PublicServiceSummaryCubit,
        AbsNormalState<List<PublicServiceSummaryModel>>>(
      builder: (context, state) {
        int compalaintCount = (state.data?.firstWhereOrNull((ele) =>
                        (ele.title ?? "").toLowerCase().contains('complain'))
                    as PublicServiceSummaryModel?)
                ?.count ??
            0;
        int suggestionCount = (state.data?.firstWhereOrNull((ele) =>
                        (ele.title ?? "").toLowerCase().contains('suggestion'))
                    as PublicServiceSummaryModel?)
                ?.count ??
            0;
        int planningCount = (state.data?.firstWhereOrNull((ele) =>
                        (ele.title ?? "").toLowerCase().contains('planning'))
                    as PublicServiceSummaryModel?)
                ?.count ??
            0;

        int emergencyCount = (state.data?.firstWhereOrNull((ele) =>
                        (ele.title ?? "").toLowerCase().contains('alert'))
                    as PublicServiceSummaryModel?)
                ?.count ??
            0;

        return GestureDetector(
          onTap: () {
            getIt<NavigationService>()
                .pushNamed(RouteName.homeModulePendingScreen);
          },
          child: ShadowBorderContainer(
            child: Padding(
              padding: EdgeInsets.all(5.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      TextWidget(
                        '📢 ',
                      ),
                      TextWidget(
                        'आवेदनहरू',
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Summary Rows
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        compalaintCount > 0
                            ? '🧾 $compalaintCount गुनासो'
                            : '🧾 गुनासो',
                      ),
                      TextWidget(
                        suggestionCount > 0
                            ? '💡 $suggestionCount सुझावह'
                            : '💡 सुझाव',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        planningCount > 0
                            ? '🛠️ $planningCount योजना'
                            : '🛠️ योजना',
                      ),
                      TextWidget(
                        emergencyCount > 0
                            ? '🚨 $emergencyCount आपतकालीन अलर्टह'
                            : '🚨 आपतकालीन अलर्ट',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
