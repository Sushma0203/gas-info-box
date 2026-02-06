import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/checksum_util.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import '../model/sifaris_type_model.dart';

class SifarisTypeView extends StatelessWidget {
  final SifarisTypeModel data;
  final String? sno;
  SifarisTypeView({required this.data, required this.sno});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteName.sifarisSubTypeListScreen,
          arguments: data,
        );
      },
      child: ShadowBorderContainer(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextWidget(
                checkLangAndSetNum(sno! + ". "),
              ),
              Text(
                isEnglish ? data.nameEn ?? "=" : data.nameNp ?? "-",
              ),
              // Expanded(
              //     child: Container(
              //         alignment: Alignment.centerRight,
              //         child: Image(image: AssetImage(image),height: 35,width: 35,color: Colors.blueAccent,)))
            ],
          ),
        ),
      ),
    );
  }
}
