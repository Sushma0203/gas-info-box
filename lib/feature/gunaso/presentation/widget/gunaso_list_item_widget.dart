import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
import 'package:timeago/timeago.dart' as timeago;

class GunasoListItemWidget extends StatelessWidget {
  final GunasoDao dao;
  const GunasoListItemWidget({super.key, required this.dao});

  @override
  Widget build(BuildContext context) {
    return GunasoItemWidget(
      address: dao.address ?? '',
      id: dao.id ?? 0,
      email: dao.email ?? '',
      mobileNo: dao.mobileNo ?? '',
      status: dao.status ?? '',
      title: dao.title ?? '',
      createdAt: dao.createdAt,
    );
    //  AuthorListTileWidget(
    //   authorListTileModel: AuthorListTileModel(
    //       authorDecorationConfig: AuthorDecorationConfig(
    //         isBorderRequired: true,
    //       ),
    //       titleConfig: AuthorTitleConfig(
    //         title: dao.title,
    //       )),
    // );
  }
}

class GunasoItemWidget extends StatelessWidget {
  final int id;
  final String title;
  final String address;
  final String mobileNo;
  final String? email;
  final String status;
  final String? createdAt;

  const GunasoItemWidget({
    Key? key,
    required this.id,
    required this.title,
    required this.address,
    required this.mobileNo,
    this.email,
    required this.status,
    this.createdAt,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFFFA726); // Amber
      case 'forwarded':
        return AppColors.primaryColor.lightModeColor; // Green
      case 'completed':
        return AppColors.successColor.lightModeColor; // Red
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();

    return Container(
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title Row
                Row(
                  children: [
                    Expanded(
                      child: TextWidget(
                        title,
                        textType: TextTypeConstants.title,
                      ),
                    ),
                    SvgImageRenderWidget(
                      svgImagePath: AssetSource.defaultAssetsSource.callSvg,
                    ),
                    4.horizontalSpace,
                    TextWidget(
                      mobileNo,
                      color: AppColors.greyColor,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Address & Email
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextWidget(
                        '$address • ${createdAt != null ? timeago.format(DateTime.parse(createdAt!)) : ''}',
                        color: AppColors.greyColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Status Indicator
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.9),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _getStatusIcon(),
                    size: 14,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    status.toUpperCase(),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStatusIcon() {
    switch (status.toLowerCase()) {
      case 'pending':
        return Icons.access_time;
      case 'forwarded':
        return Icons.transfer_within_a_station;
      case 'completed':
        return Icons.check_circle;
      default:
        return Icons.help_outline;
    }
  }
}
