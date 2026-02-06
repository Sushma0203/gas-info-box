import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/feature/educational/domain/educational_model.dart';
import 'package:gas_flutter/feature/educational/presentation/screen/educational_detail_screen.dart';

class EducationalListItemWidget extends StatelessWidget {
  final EducationalModel model;

  const EducationalListItemWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EducationalDetailsScreen(model: model),
            ),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IMAGE
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: model.imagePath != null && model.imagePath!.isNotEmpty
                    ? NetworkImageCacheWidget(
                        imageUrl: model.imagePath!,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.school, size: 40, color: Colors.grey),
                      ),
              ),

              // INFO
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // NAME
                      Text(
                        model.nameNe ?? model.name ?? "No Name",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      6.verticalSpace,

                      // ADDRESS
                      if (model.address != null && model.address!.isNotEmpty)
                        Row(
                          children: [
                            const Icon(Icons.location_on, size: 16, color: Colors.green),
                            6.horizontalSpace,
                            Expanded(
                              child: Text(
                                model.address!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.grey[700], fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      if (model.address != null && model.address!.isNotEmpty) 4.verticalSpace,

                      // INTRODUCTION
                      if (model.introduction != null && model.introduction!.trim().isNotEmpty)
                        Row(
                          children: [
                            const Icon(Icons.info_outline, size: 16, color: Colors.orange),
                            6.horizontalSpace,
                            Expanded(
                              child: Text(
                                model.introduction!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.grey[700], fontSize: 13),
                              ),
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
}
