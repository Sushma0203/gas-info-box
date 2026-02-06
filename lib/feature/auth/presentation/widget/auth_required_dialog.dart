import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';

void showAuthRequiredDialog({
  required BuildContext context,
}) {
  showCustomDialog(
    context: context,
    title: l10.login_required,
    description: l10.login_required_desc,
    dialogType: DialogType.error,
    onConfirm: () {
      getIt<BottomNavCubit>().reset();
      getIt<NavigationService>().pushNamed(
        RouteName.loginScreenRoute,
      );
    },
    onCancel: () => print("Cancelled"),
  );
  ;
}
