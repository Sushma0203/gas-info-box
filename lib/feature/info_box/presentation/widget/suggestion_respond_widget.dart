import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';

class SuggestionPlanningRespondWidget extends StatelessWidget {
  final bool isFromPlanning;
  const SuggestionPlanningRespondWidget(
      {super.key, required this.isFromPlanning});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        if (isFromPlanning) {
          // getIt<NavigationService>().pushNamed(
          //   RouteName.suggest
          // )
        }
      },
      label: TextWidget('प्रतिक्रिया दिनुहोस'),
    );
  }
}
