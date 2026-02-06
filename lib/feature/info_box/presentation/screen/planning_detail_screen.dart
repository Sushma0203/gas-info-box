// 1. Model class for Planning Detail

// 2. UI Widget for detail display
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_list_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_progress_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/sugestion_progress_status_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_respond_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class PlanningDetailScreenArgs {
  final int id;
  final String? planningName;

  PlanningDetailScreenArgs({
    required this.id,
    this.planningName,
  });
}

class PlanningDetailScreen extends StatefulWidget {
  final PlanningDetailScreenArgs planningArg;

  const PlanningDetailScreen({Key? key, required this.planningArg})
      : super(key: key);

  @override
  State<PlanningDetailScreen> createState() => _PlanningDetailScreenState();
}

class _PlanningDetailScreenState extends State<PlanningDetailScreen> {
  @override
  void initState() {
    context.read<PlanningDetailCubit>().fetchDetails(
          id: widget.planningArg.id,
        );

    getIt<PlanningProgressListCubit>().planningProgresssList(
      planningId: widget.planningArg.id.toString(),
    );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: ButtonWidget(
        title: 'पुनरावलोकन गर्नुहोस्',
        width: 180.w,
        height: 50.h,
        onTap: () {
          getIt<NavigationService>().pushNamed(RouteName.planningRespondScreen,
              arguments: PlanningRespondScreenArgs(
                isFromSuggestion: true,
                id: widget.planningArg.id,
              ));
        },
      ).visible(
        // Navigate to review screen
        getIt<MyProfileCubit>().state.myProfileState.data?.role ==
            AuthConstant.administrator,
      ),
      appBar: AppbarWidget(title: 'योजना विवरण'),
      body: BlocBuilder<PlanningDetailCubit, AbsNormalState<PlanningListDao>>(
        builder: (context, state) {
          return ScreenPadding(
            child: AbsNormalView(
              absNormalStatus: state.absNormalStatus,
              data: [state.data],
              onTapToRefresh: () {
                context.read<PlanningDetailCubit>().fetchDetails(
                      id: widget.planningArg.id,
                    );
              },
              child: ShadowBorderContainer(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DetailTile(
                          label: 'वडा नं', value: state.data?.wardNo ?? '—'),
                      DetailTile(
                          label: 'योजना सञ्चालन हुने ठेगाना',
                          value: state.data?.yojanaAddress ?? '—'),
                      DetailTile(
                          label: 'योजना बाट प्रत्यक्ष लाभ हुनेको विवरण',
                          value: state.data?.beneficiaryList ?? '—'),
                      DetailTile(
                          label: 'यस योजनासँग सम्बन्धित तथ्य र सिफारिस विवरण',
                          value: state.data?.sifarisDescription ?? '—'),
                      DetailTile(
                          label: 'योजना सञ्चालन गर्दा लाग्ने अनुमानित बजेट',
                          value: state.data?.budget ?? '—'),
                      DetailTile(
                        label: 'यो योजना पुरानो हो?',
                        value:
                            (state.data?.isOldYojana ?? false) ? 'Yes' : 'No',
                      ),
                      DetailTile(
                        label: 'कागजात',
                        value: state.data?.documentUpload != null
                            ? 'अपलोड गरियो'
                            : 'कुनै कागजात छैन',
                      ),
                      if (state.data?.serviceArea != null)
                        DetailTile(
                          label: 'सेवा क्षेत्र',
                          value: '${state.data?.serviceArea!.nameNe}',
                        ),
                      if (state.data?.programLevel != null)
                        DetailTile(
                          label: 'कार्यक्रम स्तर',
                          value: '${state.data?.programLevel!.nameNe}',
                        ),
                      if (state.data?.documentUpload != null &&
                          !(state.data?.documentUpload?.endsWith('storage') ??
                              false)) ...{
                        ImageRendererWidget(
                          height: 100.h,
                          url: state.data?.documentUpload,
                        )
                      },
                      BlocBuilder<PlanningProgressListCubit,
                          AbsPaginationState<List<PlanningProgressDao>>>(
                        builder: (context, state) {
                          return ListViewWidget<PlanningProgressDao>(
                              items: state.data ?? [],
                              padding: EdgeInsets.only(top: 10.h),
                              itemBuilder: (item, index) {
                                return TimelineItemWidget(
                                  status: item.suggestionStatus?.nameNe ?? '',
                                  description: item.remarks ?? '',
                                );
                              });
                        },
                      )
                    ],
                  ).padAll(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailTile extends StatelessWidget {
  final String label;
  final String value;

  const DetailTile({Key? key, required this.label, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: KeyValuePairWidget(
        value: value,
        label: label,
      ),
    );
  }
}
