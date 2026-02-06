import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/screen/splash_screen.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_field/cupertino_search_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field/search_text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/municipality_service/presentation/widget/munc_service_tabbar_widget.dart';
import 'package:gas_flutter/feature/municipality_service/presentation/widget/munc_service_tabview_widget.dart';

class MuncServiceScreen extends StatefulWidget {
  const MuncServiceScreen({super.key});

  @override
  State<MuncServiceScreen> createState() => _MuncServiceScreenState();
}

class _MuncServiceScreenState extends State<MuncServiceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FEFF),
      appBar: AppbarWidget(
        title: 'सेवा',
        showBackButton: false,
      ),
      body: CustomScrollView(
        slivers: [
          // SliverAppBar(
          //   primary: false,
          //   pinned: true,
          //   titleSpacing: 0,
          //   automaticallyImplyLeading: false,
          //   expandedHeight: 200.h,
          //   actions: const <Widget>[SizedBox()],
          //   // toolbarHeight: 150.h,
          //   title:
          // ),
          SliverToBoxAdapter(
            child: MuncServiceTabbarWidget().padVertical().padTop(top: 10.h),
          ),

          SliverFillRemaining(
            child: ScreenPadding(
              child: MuncServiceTabviewWidget(),
            ),
          )
        ],
      ),
    );
  }
}
