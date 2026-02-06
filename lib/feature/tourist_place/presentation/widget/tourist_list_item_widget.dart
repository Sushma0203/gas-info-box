import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/screen/tourist_detail_screen.dart';

class TouristListItemWidget extends StatelessWidget {
  final TouristDao dao;
  const TouristListItemWidget({super.key, required this.dao});

  @override
  Widget build(BuildContext context) {
    return TouristCard(
      name: dao.name?.np ?? '',
      imageUrl: dao.images?.firstOrNull ?? '',
      address: dao.address?.np ?? '',
      fee: (dao.feeStructure?.firstOrNull?.amount?.isNotEmpty ?? false)
          ? int.parse(dao.feeStructure?.firstOrNull?.amount ?? "0")
          : 0,
      openingHours:
          '${dao.openingDuration?.firstOrNull?.timeFrom ?? ''}  - ${dao.openingDuration?.firstOrNull?.timeTo ?? ''}',
    ).onTap(() {
      getIt<NavigationService>().pushNamed(
        RouteName.touristDetailScreen,
        arguments: TouristDetailScreenArg(
          dao.id.toString(),
        ),
      );
    });
  }
}

class TouristCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String address;
  final int fee;
  final String openingHours;

  const TouristCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.address,
    required this.fee,
    required this.openingHours,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.09),
            blurRadius: 6,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image on the left
          ImageRendererWidget(
            url: imageUrl,
            height: 80,
            width: 80,
          ),
          const SizedBox(width: 12),
          // Details on the right
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name
                TextWidget(
                  name,
                  textType: TextTypeConstants.title,
                  // style: const TextStyle(
                  //   fontSize: 16,
                  //   fontWeight: FontWeight.bold,
                  // ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                // Address
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: TextWidget(
                        address,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textType: TextTypeConstants.description,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Fee and Opening Hours
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.money, size: 14, color: Colors.green),
                        const SizedBox(width: 4),
                        Text(
                          fee > 0 ? 'Paid' : 'Free',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.access_time,
                            size: 14,
                            color: AppColors.primaryColor.lightModeColor),
                        const SizedBox(width: 4),
                        Text(
                          openingHours,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
