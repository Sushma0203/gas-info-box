import 'package:flutter/material.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';

import '../model/my_sifaris_list_model.dart';
import '../widget/sifaris_list_view.dart';

class MySifarisCountModel {
  final String title;
  final List<MySifarisListModel> sifarishList;
  MySifarisCountModel({required this.title, required this.sifarishList});
}

class MySifarishCountListScreen extends StatelessWidget {
  final MySifarisCountModel sifarisCountModel;
  const MySifarishCountListScreen({super.key, required this.sifarisCountModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: sifarisCountModel.title,
      ),
      body: AbsNormalView(
        absNormalStatus: AbsNormalStatus.success,
        onTapToRefresh: () {},
        child: ListView.builder(
          itemCount: sifarisCountModel.sifarishList.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return SifarisListView(
              sno: (index + 1).toString(),
              data: sifarisCountModel.sifarishList[index],
            );
          },
        ),
      ),
    );
  }
}
