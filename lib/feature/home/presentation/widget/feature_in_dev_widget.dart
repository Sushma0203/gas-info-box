import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';

class FeatureInDevWidget extends StatelessWidget {
  const FeatureInDevWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction,
            size: 80,
            color: Colors.orangeAccent,
          ),
          const SizedBox(height: 20),
          TextWidget(
            'सुविधा विकासमा छ',
            textType: TextTypeConstants.display,
          ),
          const SizedBox(height: 10),
          TextWidget(
            'यो सुविधा हाल विकास प्रक्रियामा छ। हामी यसलाई चाँडै उपलब्ध गराउने प्रयासमा छौं। कृपया केही समय प्रतीक्षा गर्नुहोस्।',
            textAlign: TextAlign.center,
            textType: TextTypeConstants.subTitle,
          ),
        ],
      ),
    );
  }
}
