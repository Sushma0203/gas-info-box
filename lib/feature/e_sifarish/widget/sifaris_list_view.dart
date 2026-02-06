import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_preview_screen.dart';
import 'package:gas_flutter/core/app_template/widget/pdf_viewer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/checksum_util.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import '../model/my_sifaris_list_model.dart';

class SifarisListView extends StatefulWidget {
  final String sno;
  final MySifarisListModel data;
  const SifarisListView({required this.sno, required this.data});

  @override
  State<SifarisListView> createState() => _SifarisListViewState();
}

class _SifarisListViewState extends State<SifarisListView> {
  ReceivePort receivePort = ReceivePort();
  int? progress;

  @override
  void initState() {
    super.initState();
    //   IsolateNameServer.registerPortWithName(receivePort.sendPort, 'downloading');

    //   receivePort.listen((dynamic data) {
    //     DownloadTaskStatus status = data[1];
    //     progress = data[2];
    //   });
    //   FlutterDownloader.registerCallback(downloadCallback);
    // }

    // static void downloadCallback(String id, int status, int progress) {
    //   final SendPort? send = IsolateNameServer.lookupPortByName('downloading');
    //   send!.send([id, status, progress]);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //       builder: (context) => SifarisDetailScreen(data),
        //     ));
        Navigator.pushNamed(context, RouteName.sifarisDetailScreen,
            arguments: widget.data);
      },
      child: ShadowBorderContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              "${checkLangAndSetNum(widget.sno)}. ",
            ),
            8.verticalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        constraints: BoxConstraints(
                          maxWidth: 0.7.sw,
                        ),
                        child: TextWidget(
                          widget.data.servicename ?? "-",
                        ),
                      ),
                      // SizedBox(
                      //   width: 5.w,
                      // ),
                      Row(
                        children: [
                          (widget.data.sifarishStatus == 5 ||
                                  widget.data.sifarishStatus == 6)
                              ? Icon(
                                  Icons.clear,
                                  size: 15.h,
                                )
                              : (widget.data.sifarishStatus == 8 ||
                                      widget.data.sifarishStatus == 7)
                                  ? Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                      size: 15.h,
                                    )
                                  : Icon(
                                      Icons.check_circle,
                                      color:
                                          AppColors.primaryColor.lightModeColor,
                                      size: 15.h,
                                    ),
                        ],
                      ),

                      // if (widget.data.sifarishStatus == 5 ||
                      //     widget.data.sifarishStatus == 6)
                      //   Image(
                      //       image: AssetImage(AppAssets.cross_ic),
                      //       height: 15.h,
                      //       width: 15.w)
                      // else if (widget.data.sifarishStatus == 8 ||
                      //     widget.data.sifarishStatus == 7)
                      //   Icon(
                      //     Icons.check_circle,
                      //     color: Colors.green,
                      //     size: 15.h,
                      //   )
                      // else
                      //   Icon(
                      //     Icons.check_circle,
                      //     color: AppColors.primaryColor,
                      //     size: 15.h,
                      //   )
                    ],
                  ),
                  8.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                        child: _verticalTextView(
                            'आवेदन मिति',
                            checkLangAndSetNum(
                                widget.data.applicationDateBs ?? "2072-08-09")),
                      ),
                      if (widget.data.downloadPath != null &&
                          (widget.data.downloadPath?.isNotEmpty ?? false)) ...{
                        InkWell(
                          onTap: () {
                            if (widget.data.downloadPath?.endsWith('jpg') ??
                                false) {
                              getIt<NavigationService>().pushNamed(
                                RouteName.imagePreviewScreen,
                                arguments: [
                                  AttachmentModel(
                                    attachmentType: AttachmentType.image,
                                    path: widget.data.downloadPath ?? '',
                                    id: 0,
                                  ),
                                ],
                              );
                            } else {
                              // getIt<NavigationService>().pushNamed(
                              //   RouteName.pdfViewrRoute,
                              //   arguments: PdfArgumentModel(
                              //     title: 'Sifarish Doc',
                              //     doc: widget.data.downloadPath,
                              //     showDownlaod: true,
                              //   ),
                              // );
                            }
                            // downloadFile(widget.data.downloadPath!,
                            //     widget.data.downloadPath!.split("/").last);
                          },
                          child: Container(
                            alignment: Alignment.center,
                            child: SvgPicture.asset(
                                AssetSource.defaultAssetsSource.documentSvg),
                          ),
                        ),
                      }
                    ],
                  ),
                  8.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                        child: _verticalTextView(
                            'स्थिति', widget.data.sifarishstatus ?? "-"),
                      ),
                      if (widget.data.receiptPath?.isNotEmpty ?? false) ...{
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => CustomPdfViewer(
                                        model: PdfArgumentModel(
                                          title: 'Sifarish Doc',
                                          doc: widget.data.receiptPath,
                                          showDownlaod: true,
                                        ),
                                      )),
                            );
                            // downloadFile(widget.data.downloadPath!,
                            //     widget.data.downloadPath!.split("/").last);
                          },
                          child: Container(
                            padding: EdgeInsets.all(3.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: Color(0xFFfb6340),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.receipt,
                              color: AppColors.whiteColor.lightModeColor,
                              size: 14.sp,
                            ),
                          ),
                        ),
                      },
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

  Widget _verticalTextView(String label, String value) {
    // return Row(
    //   children: [
    //     TextWidget(
    //       label,
    //       // style: Theme.of(NavigationService.navigatorKey.currentContext!)
    //       //     .textTheme
    //       //     .bodySmall,
    //     ),
    //     5.horizontalSpace,
    //     TextWidget(
    //       value,
    //       // style: Theme.of(NavigationService.navigatorKey.currentContext!)
    //       //     .textTheme
    //       //     .bodySmall!
    //       //     .copyWith(color: AppColors.blackColor.lightModeColor),
    //     )
    //   ],
    // );
    return KeyValuePairWidget(
      label: label,
      value: value,
      mainAxisAlignment: MainAxisAlignment.start,
    );
  }
}
