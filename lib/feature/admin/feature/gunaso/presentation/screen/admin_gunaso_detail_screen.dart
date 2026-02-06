import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_preview_screen.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/launch_url_utils.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_forward_gunaso_screen.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/no_activity_yet_widget.dart';
import 'package:gas_flutter/feature/gunaso/constants/gunaso_constants.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_detail_dao.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_cancel_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_detail_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_request_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class AdminGunasoDetailScreenArg {
  final String? id;
  final String? name;
  AdminGunasoDetailScreenArg({
    this.id,
    this.name,
  });
}

class AdminGunasoDetailScreen extends StatefulWidget {
  final AdminGunasoDetailScreenArg arg;
  const AdminGunasoDetailScreen({super.key, required this.arg});

  @override
  State<AdminGunasoDetailScreen> createState() =>
      _AdminGunasoDetailScreenState();
}

class _AdminGunasoDetailScreenState extends State<AdminGunasoDetailScreen> {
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
          floatingActionButton: Column(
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
          )..visible(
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
                background: Image.network(
              data.filePath ?? '',
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  AssetSource.defaultAssetsSource.gallerySvg,
                  fit: BoxFit.cover,
                );
              },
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
            })
                // ImageRendererWidget(
                //   url: data.filePath ?? '',
                //   fit: BoxFit.cover,
                //   height: 100.h,
                //   placeholder: AssetSource.defaultAssetsSource.gallerySvg,
                // ),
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
                        label: 'Name',
                        value: data.fullName ?? '',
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
                  label: const Text('View on Map'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    if (data.longitude != null && data.latitude != null) {
                      MapUtils.openMap(double.parse(data.latitude ?? ''),
                          double.parse(data.longitude ?? ''));
                    }
                    // open map
                    // Integrate map functionality here
                  },
                ),
                20.verticalSpace,
                TextWidget(
                  'Activity Timeline',
                  textType: TextTypeConstants.title,
                ),
                10.verticalSpace,
                TimelineWidget(
                  histories: data.handoverHistories ?? [],
                ),

                // // 10.verticalSpace,
                // // TimelineWidget(
                // //   histories: data.handoverHistories ?? [],
                // // ).visible(
                // //   getIt<MyProfileCubit>().state.data?.gunasoRole != null,
                // // ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
