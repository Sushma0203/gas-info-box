import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_preview_screen.dart';
import 'package:gas_flutter/core/app_template/widget/no_data_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_forward_gunaso_screen.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/gunaso/constants/gunaso_constants.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_detail_dao.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_cancel_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_detail_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_request_screen.dart';
import 'package:intl/intl.dart';

class GunasoDetailScreenArg {
  final String? id;
  final String? name;
  GunasoDetailScreenArg({
    this.id,
    this.name,
  });
}

class GunasoDetailScreen extends StatefulWidget {
  final GunasoDetailScreenArg arg;
  const GunasoDetailScreen({super.key, required this.arg});

  @override
  State<GunasoDetailScreen> createState() => _GunasoDetailScreenState();
}

class _GunasoDetailScreenState extends State<GunasoDetailScreen> {
  @override
  void initState() {
    context.read<GunasoDetailCubit>().fetchDetails(
          id: widget.arg.id ?? '0',
        );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GunasoDetailCubit, AbsNormalState<GunasoDetailDao>>(
      builder: (context, state) {
        return Scaffold(
          floatingActionButton: (state.data?.hasForWardAccess ?? false)
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FloatingActionButton.extended(
                      onPressed: () {
                        getIt<NavigationService>().pushNamed(
                          RouteName.adminGunasoForwardScreen,
                          arguments: AdminForwardGunasoScreenArg(
                            gunasoId: int.tryParse(
                              widget.arg.id.toString(),
                            ),
                          ),
                        );
                        // navigates to status change screen,
                      },
                      label: TextWidget(
                        'Forward Gunaso',
                        color: AppColors.whiteColor,
                      ),
                    ).visible(
                      state.data?.status?.toLowerCase() != 'completed',
                    ),
                  ],
                ).visible(
                  state.data?.status?.toLowerCase() ==
                      GunasoConstants.pendingStatus,
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FloatingActionButton.extended(
                      onPressed: () {
                        getIt<NavigationService>().pushNamed(
                          RouteName.gunasoRequestScreen,
                          arguments: GunanoRequestScreenArg(
                            gunasoDetailDao: state.data?.copyWith(
                              isForUpdate: true,
                            ),
                          ),
                        );
                      },
                      label: TextWidget(
                        'Update',
                        color: AppColors.whiteColor,
                      ),
                    ).visible(state.data?.status?.toLowerCase() !=
                        GunasoConstants.commpletStatus),
                    10.verticalSpace,
                    FloatingActionButton.extended(
                      onPressed: () {
                        showCustomDialog(
                          context: context,
                          title: 'Cancel Gunaso',
                          description:
                              'Are you sure you want to cancel this Gunso?. Doing so will remove it .',
                          dialogType: DialogType.confirmation,
                          onConfirm: () {
                            context.read<GunasoCancelCubit>().cancelGunaso(
                                  id: state.data?.id.toString() ?? '0',
                                );
                          },
                        );
                      },
                      label: TextWidget(
                        'Cancel',
                        color: AppColors.whiteColor,
                      ),
                    ).visible(state.data?.status?.toLowerCase() !=
                        GunasoConstants.commpletStatus),
                  ],
                )
            ..visible(
              state.data?.status?.toLowerCase() ==
                  GunasoConstants.pendingStatus,
            ),
          appBar: AppbarWidget(
            title: widget.arg.name ?? 'Gunaso Detail',
          ),
          body: AbsNormalView(
            loadingWidget: ListItemShimmer(),
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {},
            child: GunasoDetailWidget(
              data: state.data ?? GunasoDetailDao(),
            ),
          ),
        );
      },
    );
  }
}

class GunasoDetailWidget extends StatelessWidget {
  final GunasoDetailDao data;

  const GunasoDetailWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        if (data.filePath != null)
          SliverAppBar(
            expandedHeight: 180.h,
            pinned: true,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: ImageRendererWidget(
                url: data.filePath ?? '',
                // fit: BoxFit.cover,
              ).onTap(() {
                getIt<NavigationService>().pushNamed(
                  RouteName.imagePreviewScreen,
                  arguments: [
                    AttachmentModel(
                        attachmentType: AttachmentType.image,
                        id: data.id ?? 0,
                        path: data.filePath ?? ''),
                  ],
                );
              }),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CardContainerWidget(
                  child: Column(
                    children: [
                      KeyValuePairWidget(
                        label: 'Gunaso ID',
                        value: data.id.toString(),
                      ),
                      KeyValuePairWidget(
                        label: 'Mobile No',
                        value: data.mobileNo ?? '',
                      ),
                      KeyValuePairWidget(
                        label: 'Address',
                        value: data.address ?? '',
                      ),
                    ],
                  ).padAll(),
                ),
                20.verticalSpace,
                TextWidget(
                  'Description',
                  textType: TextTypeConstants.title,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextWidget(
                    data.description ?? 'No description provided',
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(
                    Icons.map,
                  ),
                  label: const TextWidget('View on Map'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // Integrate map functionality here
                  },
                ),
                20.verticalSpace,
                // TextWidget(
                //   'Activity Timeline',
                //   textType: TextTypeConstants.title,
                // ),
                // 10.verticalSpace,
                // TimelineWidget(
                //   histories: data.handoverHistories ?? [],
                // ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class TimelineWidget extends StatelessWidget {
  final List<TimelineDao> histories;

  const TimelineWidget({super.key, required this.histories});
  @override
  Widget build(BuildContext context) {
    return Column(
        children: histories.isNotEmpty
            ? histories
                .map((e) => TimelineItemWidget(
                      date: e.updatedAt ?? '',
                      description: e.handoverReason ?? '',
                      status: e.status,
                      userName: e.fromUser?.name,
                    ))
                .toList()
            : [
                20.verticalSpace,
                NoDataFoundWidget(
                  msg: 'No activity history found.',
                ).center(),
              ]);
  }
}

class TimelineItemWidget extends StatelessWidget {
  final String? date;
  final String description;
  final String? status; // Optional: e.g. "Completed"
  final String? userName; // Optional: from_user
  final bool isLast; // Optional flag for timeline tail

  const TimelineItemWidget({
    super.key,
    this.date,
    required this.description,
    this.status,
    this.userName,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🎯 Timeline Dot and Line
        Column(
          children: [
            Container(
              width: 20.h,
              height: 20.h,
              decoration: BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 60,
                color: primaryColor.withOpacity(0.5),
              ),
          ],
        ),
        const SizedBox(width: 16),

        // 📦 Content
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (date != null)

                  // 🕒 Date
                  Text(
                    formatReadableDate(date!),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                const SizedBox(height: 6),

                // 📄 Description
                Text(
                  description,
                  style: const TextStyle(fontSize: 15),
                ),

                // 👤 Optional user & status
                if (userName != null || status != null)
                  const SizedBox(height: 8),
                if (userName != null)
                  Text(
                    "By: $userName",
                    style: const TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: Colors.black87,
                    ),
                  ),
                if (status != null)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      status!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

String formatReadableDate(String dateTimeString) {
  final dateTime = DateTime.parse(dateTimeString)
      .toLocal(); // Optional: convert to local time
  final formatter =
      DateFormat('d MMMM yyyy, h:mm a'); // e.g. 21 April 2025, 4:07 PM
  return formatter.format(dateTime);
}
