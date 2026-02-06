import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/auth_header_widget.dart';

class AuthHeaderScaffoldWidget extends StatefulWidget {
  final List<Widget> children;
  final MainAxisAlignment? mainAxis;
  final CrossAxisAlignment? crossAxis;
  final VoidCallback? onBackTapped;

  const AuthHeaderScaffoldWidget({
    super.key,
    required this.children,
    this.mainAxis,
    this.crossAxis,
    this.onBackTapped,
  });

  @override
  State<AuthHeaderScaffoldWidget> createState() =>
      _AuthHeaderScaffoldWidgetState();
}

class _AuthHeaderScaffoldWidgetState extends State<AuthHeaderScaffoldWidget> {
  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: AppColors.primaryColor.lightModeColor,
    ));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        children: [
          AuthHeaderWidget(
            onBackTapped: widget.onBackTapped,
          ),
          ScreenPadding(
            child: Column(
              mainAxisAlignment: widget.mainAxis ?? MainAxisAlignment.start,
              crossAxisAlignment: widget.crossAxis ?? CrossAxisAlignment.start,
              children: widget.children,
            ),
          ),
        ],
      )),
    );
    ;
  }
}
