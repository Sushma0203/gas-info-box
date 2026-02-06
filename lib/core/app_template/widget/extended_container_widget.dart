import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/app_template/widget/pdf_viewer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/download_utils.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/law_dao.dart';

class ExtendableContainer extends StatefulWidget {
  final DoItLaw law;

  ExtendableContainer({required this.law});

  @override
  _ExtendableContainerState createState() => _ExtendableContainerState();
}

class _ExtendableContainerState extends State<ExtendableContainer> {
  @override
  Widget build(BuildContext context) {
    return ShadowBorderContainer(
      borderRadius: 10.r.r,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: TextWidget(
              widget.law.title ?? "-",
              textType: TextTypeConstants.title,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: () {
                  var document = getImageUrlFromHtmlHref(widget.law.document!);
                  var encodedDOC = Uri.decodeFull(document!);
                  getIt<NavigationService>().pushNamed(
                    RouteName.pdfViewer,
                    arguments: PdfArgumentModel(
                        title: widget.law.title,
                        doc: encodedDOC.split(",").first),
                  );
                },
                child: Icon(Icons.remove_red_eye_outlined),
              ),
              10.horizontalSpace,
              InkWell(
                  onTap: () {
                    if (widget.law.document != null &&
                        widget.law.document!.isNotEmpty) {
                      var document =
                          getImageUrlFromHtmlHref(widget.law.document!);
                      var encodedDOC = Uri.decodeFull(document!);
                      print(encodedDOC);
                      DownloadUtils().downloadFile(encodedDOC.split(",").first,
                          encodedDOC.split("/").last);
                    }
                  },
                  child: SvgPicture.asset(
                    AssetSource.defaultAssetsSource.documentSvg,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
