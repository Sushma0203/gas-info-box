// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
// import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
// import 'package:gas_flutter/core/app_template/widget/no_data_widget.dart';
// import 'package:gas_flutter/core/constants/app_colors.dart';
// import 'package:gas_flutter/core/extension/widget_extension.dart';
// import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
// import 'package:gas_flutter/feature/health/domain/dao/health_care_detail_dao.dart';

// class HealthServiceServiceListWidget extends StatefulWidget {
//   final List<Services> services;

//   const HealthServiceServiceListWidget({
//     super.key,
//     required this.services,
//   });

//   @override
//   State<HealthServiceServiceListWidget> createState() =>
//       _HealthServiceServiceListWidgetState();
// }

// class _HealthServiceServiceListWidgetState
//     extends State<HealthServiceServiceListWidget> {
//   ValueNotifier<List<int>> _servicesList = ValueNotifier([]);
//   @override
//   Widget build(BuildContext context) {
//     return widget.services.isNotEmpty
//         ? ListViewWidget<Services>(
//             items: widget.services,
//             itemBuilder: (item, index) {
//               return ValueListenableBuilder(
//                   valueListenable: _servicesList,
//                   builder: (context, serviceId, _) {
//                     return AuthorListTileWidget(
//                       authorListTileModel: AuthorListTileModel(
//                         authorImageConfig: AuthorImageConfig(
//                             imageSize: 40.sp, isToDisplayAuthor: false),
//                         authorDecorationConfig: AuthorDecorationConfig(
//                           isBorderRequired: true,
//                         ),
//                         titleConfig: AuthorTitleConfig(
//                           title: item.name ?? '',
//                           suffixWidget: Icon(
//                             !serviceId.contains(item.id)
//                                 ? CupertinoIcons.chevron_down
//                                 : CupertinoIcons.chevron_up,
//                             color: getColorByTheme(
//                               context: context,
//                               colorClass: AppColors.svgIconColor,
//                             ),
//                             size: 18.sp,
//                           ),
//                         ),
//                         descConfig: AuthorTitleConfig(
//                           title: item.serviceProvideOffice,
//                         ),
//                         bottomWidget: Column(
//                           children: [
//                             Divider(
//                               thickness: 0.2,
//                             ),
//                             KeyValuePairWidget(
//                               label: 'Office',
//                               value: item.serviceProvideOffice ?? '--',
//                             ),
//                             KeyValuePairWidget(
//                               label: 'Room No.',
//                               value: item.serviceProvideRoomNo ?? '--',
//                             ),
//                             KeyValuePairWidget(
//                               label: 'Contact No.',
//                               value: item.serviceProvideContactNo ?? '--',
//                             ),
//                             KeyValuePairWidget(
//                               label: 'Process',
//                               value: item.serviceProcess ?? '--',
//                             ),
//                             KeyValuePairWidget(
//                               label: 'Time',
//                               value: item.serviceOpenTime ?? '--',
//                             ),
//                             KeyValuePairWidget(
//                               label: 'Fee',
//                               value: item.serviceCharge ?? 'Free',
//                             ),
//                             KeyValuePairWidget(
//                               label: 'Responsible Person',
//                               value: item.responsiblePersons
//                                       ?.map((e) => e)
//                                       .toString() ??
//                                   '',
//                             ),
//                           ],
//                         ).visible(
//                           serviceId.contains(item.id),
//                         ),
//                       ),
//                     ).padHorizontal().onTap(() {
//                       _servicesList.value =
//                           _servicesList.value.isNotEmpty ? [] : [item.id!];
//                     });
//                   });
//             },
//           )
//         : SizedBox(
//             height: 0.5.sh,
//             child: NoDataFoundWidget().center(),
//           );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_service_model.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_service_item_widget.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_detail_service_list_cubit.dart';

class HealthServiceServiceListWidget extends StatefulWidget {
  final String healthId;
  const HealthServiceServiceListWidget({
    super.key,
    required this.healthId,
  });

  @override
  State<HealthServiceServiceListWidget> createState() =>
      _HealthServiceServiceListWidgetState();
}

class _HealthServiceServiceListWidgetState
    extends State<HealthServiceServiceListWidget> {
  @override
  void initState() {
    context.read<HealthDetailServiceListCubit>().fetchDetails(
          id: widget.healthId,
          isToRefresh: true,
        );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthDetailServiceListCubit,
        AbsPaginationState<List<DeparmentServiceModel>>>(
      builder: (context, state) {
        return ScreenPadding(
          child: AbsPaginationView(
            data: state.data ?? [],
            onTapToRefresh: () {},
            onLoadMore: () {
              context.read<HealthDetailServiceListCubit>().fetchDetails(
                    id: widget.healthId,
                  );
            },
            absNormalStatus: state.absNormalStatus,
            child: ListViewWidget<DeparmentServiceModel>(
              items: state.data ?? [],
              itemBuilder: (item, index) {
                return DeparmentmodelItemWidget(
                  count: index + 1,
                  model: item,
                );
              },
            ),
          ),
        );
      },
    );
  }
}
