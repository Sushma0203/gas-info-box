import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/emegency_number_model.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoItEmergencyListView extends StatefulWidget {
  final int index;
  final EmergencyNum emergencyNum;
  DoItEmergencyListView(this.index, this.emergencyNum);

  @override
  State<DoItEmergencyListView> createState() => _DoItEmergencyListViewState();
}

class _DoItEmergencyListViewState extends State<DoItEmergencyListView> {
  @override
  Widget build(BuildContext context) {
    return ScreenPadding(
      child: ShadowBorderContainer(
        child: Row(
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: Color.fromARGB(255, 241, 246, 255),
              child: Padding(
                padding: EdgeInsets.all(5.0),
                child: _loadImage(widget.emergencyNum.title ?? ""),
              ),
            ),
            10.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    widget.emergencyNum.title ?? "",
                    textType: TextTypeConstants.title,
                  ),
                  5.verticalSpace,
                  Text(widget.emergencyNum.address ?? "",
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: AppColors.blackColor.lightModeColor)),
                  if (widget.emergencyNum.phoneNumber != null ||
                      widget.emergencyNum.phone != null)
                    Column(
                      children: [
                        5.verticalSpace,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.phone,
                              color: AppColors.primaryColor.lightModeColor,
                              size: 15,
                            ),
                            4.horizontalSpace,
                            Expanded(
                              child: Text(
                                  widget.emergencyNum.phoneNumber ??
                                      widget.emergencyNum.phone ??
                                      "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                          color: AppColors
                                              .blackColor.lightModeColor)),
                            ),
                          ],
                        ),
                      ],
                    )
                ],
              ),
            ),
            10.horizontalSpace,
            InkWell(
              onTap: () {
                launch(
                    'tel:${widget.emergencyNum.phoneNumber ?? widget.emergencyNum.phone}');
              },
              child: CircleAvatar(
                radius: 20.r,
                backgroundColor: Color.fromARGB(255, 241, 246, 255),
                child: IconButton(
                    onPressed: () {},
                    alignment: Alignment.center,
                    icon: Icon(
                      Icons.call,
                      size: 20.sp,
                      color: AppColors.primaryColor.lightModeColor,
                    )),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _loadImage(String name) {
    if (name.contains("प्रहरी")) {
      return Image.asset(AssetSource.wardInfoAssetSource.nepalPolicePng);
    } else if (name.contains("वारुणयन्त्र") || name.contains("वरुणयन्त्र")) {
      return Image.asset(AssetSource.wardInfoAssetSource.firePng);
    } else if (name.contains("एम्बुलेन्स")) {
      return Image.asset(AssetSource.wardInfoAssetSource.ambulancePng);
    } else {
      return Icon(
        Icons.place,
        color: AppColors.primaryColor.lightModeColor,
      );
    }
  }
}
