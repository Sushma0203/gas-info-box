import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/checksum_util.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import '../model/sifaris_type_model.dart';
import '../model/sifarish_subtype_model.dart';

class SifarisSubTypeItemView extends StatefulWidget {
  final String sno;
  final SifarisSubtypeModel data;
  final SifarisTypeModel typeModel;

  const SifarisSubTypeItemView(
      {Key? key,
      required this.sno,
      required this.data,
      required this.typeModel})
      : super(key: key);

  @override
  State<SifarisSubTypeItemView> createState() => _SifarisSubTypeItemViewState();
}

class _SifarisSubTypeItemViewState extends State<SifarisSubTypeItemView> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushReplacementNamed(
          context,
          RouteName.sifarisRegistrationScreen,
          arguments: widget.data,
        );
      },
      child: ShadowBorderContainer(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              checkLangAndSetNum(widget.sno + ".  "),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    isEnglish
                        ? widget.data.nameEn ?? ""
                        : widget.data.nameNp ?? "",
                    textType: TextTypeConstants.title,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (widget.data.sifarisChargeType != null)
                        _buildKeyValuePair(
                            key: 'सेवा शुल्क',
                            value: widget.data.sifarisChargeType),
                      if (widget.data.isCitizenshipRequired != null)
                        _buildKeyValuePair(
                          key: 'नागरिकता',
                          value: widget.data.isCitizenshipRequired!
                              ? 'आवश्यक छ'
                              : 'आवश्यक छैन',
                        )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyValuePair({required String key, String? value}) {
    // return Padding(
    //   padding: EdgeInsets.symmetric(vertical: 5),
    //   child: Row(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     mainAxisAlignment: MainAxisAlignment.start,
    //     children: [
    //       Text(key),
    //       10.horizontalSpace,
    //       Text(
    //         value ?? "-",
    //         style: Theme.of(context)
    //             .textTheme
    //             .bodyMedium!
    //             .copyWith(color: AppColors.blackColor.lightModeColor),
    //       )
    //     ],
    //   ),
    // );

    return KeyValuePairWidget(
      mainAxisAlignment: MainAxisAlignment.start,
      label: key,
      value: value ?? "-",
      valueTextOptions: TextOptions(
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
