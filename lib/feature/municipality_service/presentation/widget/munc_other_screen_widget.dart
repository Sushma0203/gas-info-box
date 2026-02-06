import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/view_all_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_screen.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/ward_info_widget.dart';

class MuncOtherScreenWidget extends StatefulWidget {
  const MuncOtherScreenWidget({super.key});

  @override
  State<MuncOtherScreenWidget> createState() => _MuncOtherScreenWidgetState();
}

class _MuncOtherScreenWidgetState extends State<MuncOtherScreenWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ViewAllWidget(
          onTap: () {},
          title: l10.view_all,
        ),
        10.verticalSpace,
        WardInfoView(),
      ],
    );
  }
}
