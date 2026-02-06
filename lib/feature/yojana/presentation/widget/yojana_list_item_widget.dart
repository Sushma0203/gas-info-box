import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_generator.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_model.dart';
import 'package:gas_flutter/feature/yojana/domain/yojana_model.dart';
import 'package:gas_flutter/feature/yojana/presentation/screen/yojana_detail_screen.dart';
import 'package:timeago/timeago.dart' as timeago;
class YojanaListItemWidget extends StatelessWidget {
  final YojanaModel dao;
  const YojanaListItemWidget({super.key, required this.dao});

  Color _getTypeColor() {
    switch (dao.yojanaType?.id) {
      case 1:
        return const Color(0xFFFB8C00); // Orange
      case 2:
        return const Color(0xFF2E7D32); // Green
      case 3:
        return const Color(0xFFD32F2F); // Red
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon() {
    switch (dao.yojanaType?.id) {
      case 1:
        return Icons.apartment;
      case 2:
        return Icons.construction;
      case 3:
        return Icons.check_circle;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final typeColor = _getTypeColor();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          getIt<NavigationService>().pushNamed(
            RouteName.yojanaDetailScreen,
            arguments: YojanaDetailScreenArg(dao.id.toString()),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              /// LEFT COLOR INDICATOR
              Container(
                width: 6,
                height: 110,
                decoration: BoxDecoration(
                  color: typeColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TITLE
                      TextWidget(
                        dao.yojanaName ?? '-',
                        textType: TextTypeConstants.title,
                      ),

                      8.verticalSpace,

                      /// TYPE + WARD
                      Row(
                        children: [
                          Icon(
                            _getTypeIcon(),
                            size: 16,
                            color: typeColor,
                          ),
                          6.horizontalSpace,
                          TextWidget(
                            dao.yojanaType?.nameNe ?? '-',
                            // color: typeColor,
                          ),
                          12.horizontalSpace,
                          Icon(
                            Icons.location_on,
                            size: 16,
                            color: Colors.grey,
                          ),
                          4.horizontalSpace,
                          TextWidget(
                            'वार्ड ${dao.wardNo ?? '-'}',
                            color: AppColors.greyColor,
                          ),
                        ],
                      ),

                      8.verticalSpace,

                      /// DATE ROW
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 14,
                            color: Colors.grey,
                          ),
                          6.horizontalSpace,
                          TextWidget(
                            dao.startDate ?? '-',
                            color: AppColors.greyColor,
                          ),
                        ],
                      ),

                      12.verticalSpace,

                      /// FOOTER
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _budgetChip(typeColor),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// BUDGET CHIP
  Widget _budgetChip(Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.account_balance_wallet, size: 14, color: color),
          6.horizontalSpace,
          Text(
            'रु. ${dao.budget ?? '-'}',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
