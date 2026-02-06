import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/auth_header_scaffold_widget.dart';

class AuthLanguageChooseScreen extends StatefulWidget {
  const AuthLanguageChooseScreen({super.key});

  @override
  State<AuthLanguageChooseScreen> createState() =>
      _AuthLanguageChooseScreenState();
}

class _AuthLanguageChooseScreenState extends State<AuthLanguageChooseScreen> {
  @override
  Widget build(BuildContext context) {
    return AuthHeaderScaffoldWidget(
      children: [
        TextWidget(l10.localeName)
      ],
    );
  }
}
