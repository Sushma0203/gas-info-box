import 'package:flutter/material.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/auth_required_dialog.dart';

class LoginRequiredWidget extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  const LoginRequiredWidget({
    super.key,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (!AppGlobalVarData.isAuthenticated) {
          showAuthRequiredDialog(context: context);
        } else {
          onTap();
        }
      },
      child: SizedBox(
        child: child,
      ),
    );
  }
}
