import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widget/sifaris_widget.dart';

class NewSifarisScreen extends StatelessWidget {
  const NewSifarisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        backgroundColor: AppColors.whiteColor.lightModeColor,
        showBackButton: true,
        title: 'Sifarish',
      ),
      body: SingleChildScrollView(
        child: ScreenPadding(
            child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sifarish',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      width: 222.w,
                      child: Text(
                        "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's",
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            color: AppColors.darkGreyColor.lightModeColor),
                      ),
                    ),
                  ],
                ),
                SvgPicture.asset(
                  AssetSource.appIconPng,
                )
              ],
            ),
            SizedBox(height: 11.h),
            // ESifarisScreenWidget(),
            SizedBox(
              height: 28.h,
            ),
          ],
        )),
      ),
    );
  }
}
