import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_dao.dart';
import 'package:url_launcher/url_launcher.dart';

class WardItemWidget extends StatelessWidget {
  final WardDao dao;
  const WardItemWidget({super.key, required this.dao});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final String headName =
        isEnglish ? dao.wardHead?.name ?? '' : dao.wardHead?.nameNe ?? '';
    final String subtitle = isEnglish
        ? (dao.wardHead?.designation?.name ?? 'Member')
        : (dao.wardHead?.designation?.nameNe ?? 'सदस्य');
    // final String location =
    //     isEnglish ? dao.nam ?? '' : dao.locationNe ?? 'जोरपाटी';
    final String slogan = dao.slogan ?? '';

    return Card(
      // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 1,
      // color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ward title and location
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  'वार्ड नं ${dao.wardNo}, ${dao.addressNp}',
                  color: AppColors.primaryColor,
                  textType: TextTypeConstants.custom,
                  textOptions: TextOptions(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2),
                Container(
                  height: 0.5,
                  width: double.infinity,
                  color: AppColors.primaryColor.lightModeColor,
                ),
              ],
            ),
            SizedBox(height: 14.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: ImageRendererWidget(
                      url: dao.image ?? '',
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                // Name, subtitle, icons
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        headName,
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2),
                      TextWidget(
                        subtitle,
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          _circleIconButton(
                            icon: Icons.call,
                            color: Colors.green,
                            onTap: () {
                              final phone =
                                  dao.phoneNo?.replaceAll(' ', '') ?? '';
                              if (phone.isNotEmpty) {
                                launchUrl(Uri.parse('tel:$phone'));
                              }
                            },
                          ),
                          SizedBox(width: 16),
                          _circleIconButton(
                            icon: Icons.email,
                            color: Colors.deepPurple,
                            onTap: () {
                              final email = dao.email ?? '';
                              if (email.isNotEmpty) {
                                launchUrl(Uri.parse('mailto:$email'));
                              }
                            },
                          ),
                          SizedBox(width: 16),
                          _circleIconButton(
                            icon: Icons.location_on,
                            color: Colors.cyan,
                            onTap: () {
                              final location = dao.addressNp ?? '';
                              final latitude = dao.latitude ?? '';
                              final longitude = dao.longitude ?? '';
                              if (location.isNotEmpty &&
                                  latitude.isNotEmpty &&
                                  longitude.isNotEmpty) {
                                launchUrl(Uri.parse(
                                    'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude'));
                              }
                              // You can implement location logic here
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (slogan.isNotEmpty) ...[
              SizedBox(height: 18),
              Divider(color: Colors.grey.shade300),
              SizedBox(height: 8),
              Text(
                slogan,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  fontSize: 14,
                  color: Colors.teal.shade900,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _circleIconButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color.withOpacity(0.18),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 26),
      ),
    );
  }
}
