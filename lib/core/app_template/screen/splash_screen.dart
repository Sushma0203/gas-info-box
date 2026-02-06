import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/asset_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/go_route_config.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 1), () {
      getIt<NavigationService>().pushReplacementNamed(
        RouteName.gasLandingRoute,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AssetRendererWidget(
                  asset: AssetSource.appIconPng,
                  height: 200.h,
                ).center(),
                20.verticalSpace,
                TextWidget(
                  'गोकर्णेश्वर नगरपालिका',
                  textType: TextTypeConstants.display,
                ).center(),
                20.verticalSpace,
                TextWidget(
                  'साँस्कृतिक धरोहर सहितको समृद्ध सहर ! धार्मिक, मौलिकता र विशिष्ट अस्तित्व वोकेको गोकर्णेश्वर नगर !!',
                  textType: TextTypeConstants.description,
                  textAlign: TextAlign.center,
                ).center(),
              ],
            ),
          ),
          AssetRendererWidget(
            asset: AssetSource.brandingIconSplashPng,
          ),
        ],
      ),
    );
  }
}
