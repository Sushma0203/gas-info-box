import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/utils/launch_url_utils.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/important_place_dao.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';

class ImportantPlacesWidget extends StatelessWidget {
  final int index;
  final DoItImportantPlace place;

  ImportantPlacesWidget({required this.index, required this.place});

  @override
  Widget build(BuildContext context) {
    return ScreenPadding(
      child: ShadowBorderContainer(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Text(
            //   checkLangAndSetNum(
            //     index.toString() + ".",
            //   ),
            //   style: Theme.of(context)
            //       .textTheme
            //       .titleLarge!
            //       .copyWith(color: AppColors.blackColor),
            // ),
            // SizedBox(
            //   width: 10,
            // ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            TextWidget(
                              place.title ?? "",
                              textType: TextTypeConstants.title,
                            ),
                            5.verticalSpace,
                            Text(place.category ?? " ",
                                style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          if (place.latitude != null &&
                              place.longitude != null) {
                            await MapUtils.openMap(
                                double.parse(place.latitude!),
                                double.parse(place.longitude!));
                          } else {
                            showErrorToast(message: "Couldn't open map");
                          }
                        },
                        child: Container(
                            height: 40.h,
                            width: 40.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 241, 246, 255),
                              borderRadius: BorderRadius.circular(20.h),
                            ),
                            child: Icon(
                              Icons.place,
                              color: AppColors.primaryColor.lightModeColor,
                            )),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
