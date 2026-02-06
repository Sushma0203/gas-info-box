import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';

class TouristDetailBasicInfoWidget extends StatelessWidget {
  final TouristDao dao;
  const TouristDetailBasicInfoWidget({super.key, required this.dao});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        KeyValuePairWidget(
          label: 'Address',
          value: dao.address?.np ?? '',
        ),
        KeyValuePairWidget(
          label: 'Fee Structure',
          value: 'Rs ${dao.feeStructure?.firstOrNull?.amount ?? '--'}',
        ),
        KeyValuePairWidget(
          label: 'Opening Duration',
          value: '',
//            '''

// Day : ${dao.openingDuration? ?? '--'},
// Time : ${dao.openingDuration? ?? '--'}''',
        ),
        KeyValuePairWidget(
          label: 'Closing Duration',
          value: '''
''',
        ),
      ],
    );
  }
}
