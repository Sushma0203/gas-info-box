import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/l10n/app_localizations.dart';

// ignore: must_be_immutable
class CustomRoundedContainer extends StatelessWidget {
  final String? image;
  final String keys;
  final String? value;
  final double? height;
  final double? width;
  final Color? colors;
  final List<Color>? assetBackGradientColor;
  final bool showDownloadIcon;

  CustomRoundedContainer(
      {required this.image,
      required this.keys,
      this.width,
      this.height,
      this.assetBackGradientColor,
      this.value,
      this.colors,
      this.showDownloadIcon = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: colors,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: height ?? 30.h,
              width: width ?? 30.w,
              padding: EdgeInsets.all(5.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: assetBackGradientColor ??
                      [
                        AppColors.primaryColor.lightModeColor,
                        AppColors.primaryColor.lightModeColor,
                      ],
                ),
                color: colors ?? AppColors.primaryColor.lightModeColor,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Image(
                image: AssetImage(image ?? ''),
                height: 10.h,
                width: 10.w,
                color: colors == Colors.white
                    ? AppColors.primaryColor.lightModeColor
                    : Colors.white,
              ),
            ),
            10.w.horizontalSpace,
            if (!showDownloadIcon)
              Expanded(
                child: Container(
                  height: 50.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        value ?? "",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold),
                        maxLines: 1,
                      ),
                      Text(
                        keys,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: AppColors.blackColor.lightModeColor,
                            ),
                      )
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(children: [
                        TextSpan(
                          text: "Download Document: ",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 17.sp,
                          ),
                        ),
                        WidgetSpan(
                          child: Icon(
                            Icons.cloud_download,
                            color: Colors.blueAccent,
                            size: 25.h,
                          ),
                        ),
                      ]),
                    ),
                    Text(keys)
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }
}
