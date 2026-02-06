import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/tabbar_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/planning_list_widget.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/suggestion_list_widget.dart';

class PlanningSuggestionScreen extends StatefulWidget {
  const PlanningSuggestionScreen({super.key});

  @override
  State<PlanningSuggestionScreen> createState() =>
      _PlanningSuggestionScreenState();
}

class _PlanningSuggestionScreenState extends State<PlanningSuggestionScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child:
          // Scaffold(
          //   appBar: AppbarWidget(
          //     title: 'आवेदन',
          //   ),
          // body:
          Column(
        children: [
          CustomTabBar(
            tabs: [
              Tab(
                text: 'योजना',
              ),
              Tab(
                text: 'सुझाव',
              ),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ScreenPadding(
                  child: PlanningListWidget().padTop(
                    top: 15.h,
                  ),
                ),
                ScreenPadding(
                  child: SuggestionListWidget().padTop(
                    top: 15.h,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // ),
    );
  }
}
