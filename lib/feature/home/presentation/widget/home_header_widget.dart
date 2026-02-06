import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field/search_text_field_widget.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircularCachedNetworkImage(
          imageUrl: '',
        ),
        SearchTextFieldWidget(
          hintText: 'Search...',
        )
      ],
    );
  }
}
