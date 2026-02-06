import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_preview_screen.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/checksum_util.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/sifarish_payment_screen.dart';
import '../bloc/sifarish_detail/sifarish_detail_bloc.dart';
import '../model/my_sifaris_list_model.dart';
import '../model/sifarish_detail_model.dart';

class SifarisDetailScreen extends StatefulWidget {
  final MySifarisListModel mySifarisListModel;

  SifarisDetailScreen(this.mySifarisListModel);

  @override
  _SifarisDetailScreenState createState() => _SifarisDetailScreenState();
}

class _SifarisDetailScreenState extends State<SifarisDetailScreen> {
  @override
  void initState() {
    getIt<SifarishDetailBloc>()
      ..add(LoadingEvent())
      ..add(FetchSifarishDetailEvent(
          id: widget.mySifarisListModel.appliedSifarishId.toString()));
    super.initState();

    print('Sifarish List model: ${widget.mySifarisListModel.toJson()}');
  }

  Widget _verticalKeyValuePairWidget(String? key, String? value) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            key ?? "",
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Flexible(
            child: TextWidget(
              value ?? "",
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoAndPayemtButton({
    required String message,
    String? status,
    required int serviceId,
    required int serviceAmount,
    required Map<String, dynamic> sifarisrateinfo,
    required String serviceName,
    required int wardId,
    required int applicantId,
  }) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: Colors.blue[50], borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info,
                color: AppColors.primaryColor.lightModeColor,
              ),
              // Image(image: AssetImage(AssetsPath.info_icon),color: Colors.white,height: 30,width: 30,),
              SizedBox(
                width: 10,
              ),
              Text(
                "जानकारी",
                style: TextStyle(
                    fontSize: 15,
                    color: AppColors.primaryColor.lightModeColor,
                    fontWeight: FontWeight.w400),
              )
            ],
          ),
          SizedBox(
            height: 15,
          ),
          // Text(AppLocalizations.of(context)!.info,style: TextStyle(fontSize: 20,color: Colors.white),),
          SizedBox(
            height: 15,
          ),
          ButtonWidget(
            title: 'Pay',
            onTap: () => getIt<NavigationService>().pushNamed(
                RouteName.sifarishPaymentScreen,
                arguments: SifarishPaymentModel(
                  wardId: wardId,
                  sifarishId: widget.mySifarisListModel.appliedSifarishId ?? 0,
                  sifarishRateInfo: sifarisrateinfo,
                  totalSifarishRate: serviceAmount.toString(),
                )),
          ),
          10.verticalSpace,
          // CustomButton(
          //   btnTitle: l10.downLoadDocument,
          //   onPressed: () {},
          // )
        ],
      ),
    );
  }

  // to add values in dropdowns current values
  void checkDropdownAndReplaceVal(MapEntry<String, dynamic> map) {
    if ((map.value is Map) &&
        map.value.containsKey("dropdown") &&
        map.value['dropdown'] &&
        map.value['options'] is List) {
      map.value['options'].forEach((e) {
        if (map.value['value'] == e['key']) {
          map.value['value'] = e['value'];
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppbarWidget(
          title: 'Sifarish Detail',
        ),
        body: Column(
          children: [
            Expanded(
                child: Container(
              padding: EdgeInsets.all(10),
              color: Colors.white,
              child: BlocBuilder<SifarishDetailBloc, SifarishDetailStateImp>(
                builder: (context, state) {
                  if (state.status == SifarishDetailStatus.success) {
                    var entries = state.data.applicantSifarisInfo?.entries;
                    var documents = state.data.applicantDocInfo;
                    var paymentData = state.data.applicantSifarisInfo;
                    paymentData?.addAll({
                      'payment_status_id': '3',
                      'service_rate': {'value': 1000},
                      'service_name': 'Test Service',
                      'service_id': 1,
                      'apply_ward_no': 5,
                      'service_rate_info': {
                        'value': {'1': '1000'}
                      }
                    });

                    List<MapEntry<String, dynamic>> list =
                        List.empty(growable: true);

                    entries!.forEach((element) {
                      var obj = element.value;
                      list.add(element);
                    });

                    return RefreshIndicator(
                      onRefresh: () async {
                        getIt<SifarishDetailBloc>()
                          ..add(LoadingEvent())
                          ..add(
                            FetchSifarishDetailEvent(
                              id: widget.mySifarisListModel.appliedSifarishId
                                  .toString(),
                            ),
                          );
                      },
                      child: SingleChildScrollView(
                        physics: AlwaysScrollableScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // if(widget.mySifarisListModel.sifarishStatus==8)
                            // _infoAndPayemtButton("pay sifaris bill","8"),
                            // SizedBox(height: 15,),
                            Row(
                              children: [
                                Expanded(
                                  child: TextWidget(
                                    'Application Sifarish ',
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                if (widget.mySifarisListModel.sifarishStatus ==
                                    3)
                                  Expanded(
                                    child: TextWidget(
                                      'Sifarish Completed',
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: list.length,
                              itemBuilder: (context, index) {
                                var value = list[index].value;
                                checkDropdownAndReplaceVal(list[index]);
                                if (value is Map<String, dynamic> &&
                                    list[index].key != "service_rate_info") {
                                  var labelkey = isEnglish
                                      ? value['label_en'] ?? ""
                                      : value['label_np'] ?? "";
                                  var labelValue = value['value'];

                                  if (labelValue != null) {
                                    return _verticalKeyValuePairWidget(
                                        labelkey.toString(),
                                        labelValue.toString());
                                  } else {
                                    return Container();
                                  }
                                } else if (list[index].key == "service_type") {
                                  return _verticalKeyValuePairWidget(
                                      isEnglish
                                          ? "Service type"
                                          : "सेवा प्रकार",
                                      list[index].value.toString());
                                } else if (list[index].key == "servicename") {
                                  return _verticalKeyValuePairWidget(
                                      isEnglish ? "Service name" : "सेवा नाम",
                                      list[index].value.toString());
                                } else if (list[index].key ==
                                    "payment_status") {
                                  return _verticalKeyValuePairWidget(
                                      isEnglish
                                          ? "Payment status"
                                          : "भुक्तानी स्थिति",
                                      list[index].value.toString());
                                } else if (list[index].key ==
                                    "sifarish_status") {
                                  if (list[index].value == 3) {
                                    if (list[index].key == "paymentstatusId") {
                                      if (list[index].value == 3) {
                                        return InkWell(
                                          onTap: () {
                                            showToast(message: "msg");
                                          },
                                          child: _verticalKeyValuePairWidget(
                                              isEnglish
                                                  ? "Payment status"
                                                  : "भुक्तानी स्थिति",
                                              "नतिरेको"),
                                        );
                                      } else if (list[index].value == 4) {
                                      } else {
                                        return Container();
                                      }
                                    } else {
                                      return Container();
                                    }
                                  } else if (list[index].value == 8) {
                                    return Container();
                                  } else {
                                    return Container();
                                  }
                                } else if (list[index].key ==
                                    "paymentstatusId") {
                                  return Container();
                                } else if (list[index].key ==
                                    "service_rate_info") {
                                  var labelkey = isEnglish
                                      ? value['label_en'] ?? ""
                                      : value['label_np'] ?? "";
                                  var labelValue = value['value'];
                                  String data = '-';
                                  if (labelValue is Map) {
                                    labelValue.forEach((key, name) {
                                      data = name.toString();
                                    });
                                  } else {
                                    data = labelValue.toString();
                                  }
                                  return _verticalKeyValuePairWidget(
                                      labelkey, data);
                                } else {
                                  return _verticalKeyValuePairWidget(
                                      list[index]
                                          .key
                                          .replaceAll("_", " ")
                                          .toString(),
                                      list[index].value.toString());
                                }
                                return null;
                              },
                            ),

                            ListView.builder(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: documents!.length,
                                itemBuilder: (context, index) {
                                  List<String> imageList = documents
                                      .map((e) => e.filePath?.path1 ?? '')
                                      .toList();
                                  List<String> titleList = documents
                                      .map((e) => isEnglish
                                          ? e.labelEn ?? ''
                                          : e.labelNp ?? '')
                                      .toList();
                                  return documentView(
                                    documents[index],
                                    index + 1,
                                    imageList,
                                    titleList,
                                  );
                                }),

                            if (paymentData?['payment_status_id'] == "3") ...{
                              _infoAndPayemtButton(
                                message: 'message',
                                status: "status",
                                serviceAmount: paymentData?['service_rate']
                                    ['value'],
                                serviceId: paymentData?['service_id'],
                                sifarisrateinfo:
                                    paymentData?['service_rate_info']['value'],
                                serviceName: paymentData?['servicename'],
                                wardId: paymentData?['apply_ward_no'],
                                applicantId: 892,
                              ),
                            }
                          ],
                        ),
                      ),
                    );
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ))
          ],
        ));
  }

  Widget documentView(
    ApplicantDocInfo doc,
    int index,
    List<String> imageList,
    List<String> titleList,
  ) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${checkLangAndSetNum(
              (index).toString(),
            )} .${isEnglish ? doc.labelEn ?? "" : doc.labelEn ?? ""}",
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: AppColors.blackColor.lightModeColor),
          ),
          SizedBox(
            height: 10,
          ),
          if (doc.filePath?.path1 != null) ...{
            InkWell(
              onTap: () {
                getIt<NavigationService>().pushReplacementNamed(
                  RouteName.imagePreviewScreen,
                  arguments: imageList
                      .map(
                        (e) => AttachmentModel(
                          attachmentType: AttachmentType.image,
                          id: 1,
                          path: e,
                        ),
                      )
                      .toList(),
                );
              },
              child: Image.network(
                doc.filePath!.path1!,
                errorBuilder: (context, err, trace) {
                  return Center(
                      child: Column(
                    children: [
                      Icon(
                        Icons.info,
                        color: Colors.red,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text("Document could not load!")
                    ],
                  ));
                },
                height: 150,
                width: double.infinity,
              ),
            )
          },
          if (doc.type == 'view') ...{
            ScreenPadding(
              child: Container(
                  // radius: Radius.circular(10.r),
                  // borderType: BorderType.RRect,
                  // color: AppColors.blackColor,
                  // dashPattern: [
                  //   6,
                  //   6,
                  // ],
                  // strokeWidth: 0.5,
                  child: Container(
                padding: EdgeInsets.all(10.r),
                child: Column(
                  children: [
                    TextWidget(
                      (isEnglish ? doc.labelNp : doc.labelNp) ?? '',
                    ),
                    KeyValuePairWidget(
                        label:
                            (isEnglish ? doc.fiscalYearCode : "आर्थिक वर्ष") ??
                                '',
                        value: doc.fiscalYearCode ?? '--'),
                    KeyValuePairWidget(
                        label: (isEnglish ? doc.receiptNo : "रसिद नं") ?? '',
                        value: doc.receiptNo ?? '--'),
                    KeyValuePairWidget(
                      label:
                          (isEnglish ? doc.receiptDateBS : "रसिद मिति") ?? '',
                      value: doc.receiptDateBS ?? '--',
                    ),
                  ],
                ),
              )),
            ),
          }
        ],
      ),
    );
  }
}
