// 1. Model class for Planning Detail

// 2. UI Widget for detail display
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/datetime_utils.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_emergency_detail_screen.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/emegency_alert_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_list_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/alert_progress_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/emergency_alert_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_progress_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/sugestion_progress_status_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_respond_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/video_player_widget.dart';
import 'package:nepali_utils/nepali_utils.dart';

class EmergencyAlertDetailScreenArg {
  final String id;
  final String name;

  EmergencyAlertDetailScreenArg({
    required this.id,
    required this.name,
  });
}

class EmergencyAlertDetailScreen extends StatefulWidget {
  final EmergencyAlertDetailScreenArg emergencyDaoArg;

  const EmergencyAlertDetailScreen({
    Key? key,
    required this.emergencyDaoArg,
  }) : super(key: key);

  @override
  State<EmergencyAlertDetailScreen> createState() =>
      _EmergencyAlertDetailScreenState();
}

class _EmergencyAlertDetailScreenState
    extends State<EmergencyAlertDetailScreen> {
  @override
  void initState() {
    context
        .read<EmergencyAlertDetailCubit>()
        .fetchDetails(id: int.tryParse(widget.emergencyDaoArg.id) ?? 0);
    getIt<AlertProgressListCubit>()
        .alertProgressList(id: widget.emergencyDaoArg.id.toString());
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: BlocBuilder<EmergencyAlertDetailCubit,
          AbsNormalState<EmergecyAlertDto>>(builder: (context, state) {
        return ButtonWidget(
          title: 'पुनरावलोकन गर्नुहोस्',
          width: 180.w,
          height: 50.h,
          onTap: () {
            getIt<NavigationService>().pushNamed(
              RouteName.adminEmergencyAlertDetailScreen,
              arguments: AdminEmergencyDetailScreenArg(
                id: widget.emergencyDaoArg.id.toString(),
                name: widget.emergencyDaoArg.name,
              ),
            );

            // EmergencyAlertDetailScreen

            // EmergencyAlertDetailScreen
            // getIt<NavigationService>()
            //     .pushNamed(RouteName.adminEmergencyAlertDetailScreen,
            //         arguments: AdminEmergencyDetailScreenArg(
            //           id: widget.emergencyDao.id.toString(),
            //           name: isEnglish
            //               ? widget.emergencyDao.nameNe ??
            //                   widget.emergencyDao.name ??
            //                   '—'
            //               : '',
            //         ));
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (context) => EmergencyAlertDetailScreen(
            //               emergencyDao: widget.emergencyDao,
            //             )));
          },
        ).visible(
          // Navigate to review screen
          (state.data?.hasForWardAccess ?? false) ||
              (getIt<MyProfileCubit>().state.myProfileState.data?.role ==
                  AuthConstant.administrator),
        );
      }),
      appBar: AppbarWidget(title: 'आपतकालीन अलर्ट विवरण'),
      body: BlocBuilder<EmergencyAlertDetailCubit,
          AbsNormalState<EmergecyAlertDto>>(
        builder: (context, state) {
          return ShadowBorderContainer(
            child: AbsNormalView(
              absNormalStatus: state.absNormalStatus,
              data: [state.data],
              onTapToRefresh: () {
                context.read<EmergencyAlertDetailCubit>().fetchDetails(
                      id: int.tryParse(widget.emergencyDaoArg.id) ?? 0,
                    );
              },
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // DetailTile(label: 'वडा नं', value: widget.emergencyDao.logo ?? '—'),
                    10.verticalSpace,

                    if (state.data?.imagePath?.endsWith('.mp4') ?? false) ...{
                      SizedBox(
                        height: 200.h,
                        width: double.infinity,
                        child: VideoCarouselPlayer(
                          videoUrls: [state.data?.imagePath ?? ''],
                        ),
                      ),
                    } else ...{
                      NetworkImageCacheWidget(
                        imageUrl: state.data?.imagePath ?? '',
                        fit: BoxFit.cover,
                        height: 200.h,
                        width: double.infinity,
                      ),
                    },

                    DetailTile(
                        label: 'विवरण', value: state.data?.description ?? '—'),
                    10.verticalSpace,
                    state.data?.mobile != null
                        ? DetailTile(
                            label: 'सम्पर्क नम्बर',
                            value: state.data?.mobile ?? '—')
                        : const SizedBox.shrink(),
                    state.data?.address != null
                        ? DetailTile(
                            label: 'ठेगाना', value: state.data?.address ?? '—')
                        : const SizedBox.shrink(),
                    state.data?.longitude != null
                        ? DetailTile(
                            label: 'अक्षांश र देशान्तर',
                            value:
                                '${state.data?.latitude}, ${state.data?.longitude}')
                        : const SizedBox.shrink(),
                    state.data?.createdAt != null
                        ? DetailTile(
                            label: 'पेश गरिएको मिति',
                            value: NepaliDateFormat("yyyy-MM-dd, HH:mm a")
                                .format(NepaliDateTime.parse(
                                    state.data?.createdAt ?? '')),
                          )
                        : const SizedBox.shrink(),
                    // DetailTile(
                    //     label: 'योजना बाट प्रत्यक्ष लाभ हुनेको विवरण',
                    //     value: widget.planning.beneficiaryList ?? '—'),
                    // DetailTile(
                    //     label: 'यस योजनासँग सम्बन्धित तथ्य र सिफारिस विवरण',
                    //     value: widget.planning.sifarisDescription ?? '—'),

                    BlocBuilder<AlertProgressListCubit,
                        AbsPaginationState<List<AlertResponseDao>>>(
                      builder: (context, state) {
                        return ListViewWidget<AlertResponseDao>(
                            items: state.data ?? [],
                            padding: EdgeInsets.only(top: 10.h),
                            itemBuilder: (item, index) {
                              return TimelineItemWidget(
                                status: item.status ?? '',
                                description: item.remarks ?? '',
                              );
                            });
                      },
                    )
                  ],
                ).padAll(),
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
