import 'package:flutter/material.dart';
import 'package:gas_flutter/feature/education/domain/education_model.dart';

class EducationListItemWidget extends StatelessWidget {
  final EducationModel educationModel;
  const EducationListItemWidget({super.key, required this.educationModel});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('Education Item ${educationModel.title}'),
    );
  }
}
