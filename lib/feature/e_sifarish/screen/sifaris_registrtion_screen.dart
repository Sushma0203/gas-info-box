import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/abs/abs_normal_state.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/get_house_land_info_sifarish/get_house_land_info_sifarish_cubit.dart';
import 'package:gas_flutter/feature/e_sifarish/service.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/sifaris_dynamic_docs_upload_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/sifaris_tems_and_conditons_check_box.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import '../bloc/apply_sifaris/apply_sifaris_bloc.dart';

import '../bloc/sifarish_form/sifarish_form_bloc.dart';
import '../bloc/sifarish_list/sifaris_list_bloc.dart';
import '../model/sifarish_form_module.dart';
import '../model/sifarish_subtype_model.dart';
import '../widget/sifaris_dynamic_form.dart';

class SifarisRegistrationScreen extends StatefulWidget {
  final Function()? callBack;
  final SifarisSubtypeModel sifarisType;

  SifarisRegistrationScreen(this.sifarisType, {this.callBack});

  @override
  _SifarisRegistrationScreenState createState() =>
      _SifarisRegistrationScreenState();
}

class _SifarisRegistrationScreenState extends State<SifarisRegistrationScreen> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<Fields> fields = [];
  List<SifarishDocuments> documents = [];
  ValueNotifier<int> _rebuilt = ValueNotifier(0);
  final ValueNotifier<bool> _isChecked = ValueNotifier<bool>(false);
  Map controllers = {};
  @override
  void initState() {
    getIt<MyProfileCubit>().fetchKycProfile();
    BlocProvider.of<SifarishFormBloc>(context).add(
      FetchDynamicFormEvent(
        id: widget.sifarisType.id.toString(),
      ),
    );

    super.initState();
  }

  void increaseRebuiltCount() {
    _rebuilt.value++;
  }

  @override
  Widget build(BuildContext context) {
    increaseRebuiltCount();
    return Scaffold(
      appBar: AppbarWidget(
          title: isEnglish
              ? widget.sifarisType.nameEn ?? ""
              : widget.sifarisType.nameNp ?? ""),
      body: BlocBuilder<GetHouseLandInfoSifarishCubit,
          GetHouseLandInfoSifarishState>(
        builder: (context, landHouseState) {
          return BlocBuilder<SifarishFormBloc, SifarishFormStateImp>(
            builder: (context, state) {
              if (state.status == SifarishFormStatus.success) {
                documents = state.data.documents ?? [];
                fields = state.data.fields ?? [];

                if (landHouseState.landInfoState.absNormalStatus ==
                    AbsNormalStatus.success) {
                  if (landHouseState.houseInfoState.absNormalStatus ==
                      AbsNormalStatus.success) {
                    for (var element in fields) {
                      if (element.key == 'house_area') {
                        element.controller = TextEditingController(
                          text: landHouseState.houseInfoState.data?.houseArea,
                        );
                        element.currentValue =
                            landHouseState.houseInfoState.data?.houseArea;
                        element.enabled = false;
                      }
                      if (element.key == 'construction_date_bs') {
                        controllers[element.key].text = landHouseState
                            .houseInfoState.data?.constructionDateBs;
                        element.currentValue = landHouseState
                            .houseInfoState.data?.constructionDateBs;
                        element.enabled = false;
                      }

                      // case for floor no
                      if (element.key == 'floor_no') {
                        int floorObjectIndex = fields.indexWhere((element) =>
                            element.key ==
                            landHouseState
                                .houseInfoState.data?.houseFloorInfo?.key);
                        if (floorObjectIndex != -1) {
                          fields.removeAt(floorObjectIndex);
                          fields.insert(floorObjectIndex,
                              landHouseState.landInfoState.data!.houseInfo!);
                        }
                      }
                    }
                  } else {
                    for (var element in fields) {
                      if (element.key == 'house_area') {
                        element.controller = TextEditingController(
                          text: '',
                        );
                        element.currentValue = null;
                        element.enabled = true;
                      }
                      if (element.key == 'construction_date_bs') {
                        if (controllers[element.key] is TextEditingController) {
                          controllers[element.key].clear();
                        }

                        element.currentValue = null;
                        element.enabled = true;
                      }
                    }
                  }

                  fields.forEach(
                    (element) {
                      if (element.key == 'area') {
                        element.controller = TextEditingController(
                          text: LandUnitConversionServices()
                              .getLandAreaWithLandMeasuringUnit(
                            landMeasuringUnitId: landHouseState
                                .landInfoState.data?.landMeasuringUnit,
                            sqft: double.tryParse(landHouseState
                                    .landInfoState.data!.landArea!) ??
                                0,
                          ),
                        );
                        element.currentValue =
                            landHouseState.landInfoState.data?.landArea;
                        element.enabled = false;
                      }
                      if (element.key == 'land_measuring_unit_id') {
                        element.currentValue = element.options
                            ?.firstWhereOrNull((element) =>
                                element.key ==
                                landHouseState
                                    .landInfoState.data?.landMeasuringUnit);
                      }
                    },
                  );
                  int houseFieldIndex = fields.indexWhere((element) =>
                      element.key ==
                      landHouseState.landInfoState.data?.houseInfo?.key);
                  if (houseFieldIndex != -1) {
                    fields.removeAt(houseFieldIndex);
                    fields.insert(houseFieldIndex,
                        landHouseState.landInfoState.data!.houseInfo!);
                  } else {
                    fields.forEach((element) {
                      if (element.key == 'house_area') {
                        if (element.controller is TextEditingController) {
                          element.controller.clear();
                        }
                        element.currentValue = null;
                        element.enabled = true;
                      }
                      if (element.key == 'house_no') {
                        element.options = [];
                        element.dropdown = true;
                        element.currentValue = null;
                      }

                      if (element.key == 'construction_date_bs') {
                        if (controllers[element.key] is TextEditingController) {
                          controllers[element.key].clear();
                        }
                        element.currentValue = null;
                        element.enabled = true;
                      }
                    });
                  }
                }

                if (_rebuilt.value == 1) {
                  for (var i in fields) {
                    if (i.type == 'date') {
                      controllers.addAll({
                        i.key: TextEditingController(),
                      });
                    }
                  }
                }

                return SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (fields.length > 0)
                          ListView.builder(
                              itemCount: fields.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return ScreenPadding(
                                  child: SifarisDynamicFormElement(
                                    field: fields[index],
                                    fieldList: fields,
                                    controllers: controllers,
                                  ).padBottom(bottom: 15.h),
                                );
                              }),
                        10.verticalSpace,
                        SifarisDynamicDocUploadWidget(
                          docsList: documents,
                        ),
                        10.verticalSpace,
                        SifarisTermsAndConditionsCheckBox(
                          onChanged: (val) {
                            _isChecked.value = val;
                          },
                        ),
                        20.verticalSpace,
                        Center(
                          child: BlocListener<ApplySifarisBloc,
                              ApplySifarisStateImp>(
                            listener: (context, state) async {
                              if (state.status == ApplySifarisStatus.success) {
                                // BlocProvider.of<SifarisListBloc>(context)
                                //   ..add(LoadingEvent())
                                //   ..add(FetchSifarishEvent());
                                // widget.callBack!();

                                getIt<SifarisListBloc>()
                                  ..add(LoadingEvent())
                                  ..add(FetchSifarishEvent(status: ''));
                                showSuccessToast(
                                    message: "Sifarish successfully applied.");
                                Navigator.pop(context, true);
                                Navigator.pop(context, true);
                              } else if (state.status ==
                                  ApplySifarisStatus.failure) {
                                showErrorToast(
                                    message: state.failure?.message ??
                                        "Something went wrong!");
                              }
                            },
                            child: ScreenPadding(
                              child: ButtonWidget(
                                title: 'पेश गर्नुहोस्',
                                onTap: () async {
                                  if (_formKey.currentState!.validate() &&
                                      _isChecked.value) {
                                    Map<String, dynamic> data = {};
                                    for (var element in fields) {
                                      if (element.type == "select" ||
                                          element.type == "boolean") {
                                        // if( data[element.key].contains("id")){
                                        //   data[element.key!] =   element.currentValue.key;
                                        // }else{
                                        data[element.key!] =
                                            element.currentValue?.key;
                                        // }
                                      } else {
                                        // if (data[element.key] ==
                                        //     'initial_value') {
                                        //   element.currentValue =
                                        //       data['element_key'];
                                        // } else {

                                        // }
                                        data[element.key!] =
                                            element.currentValue;
                                      }
                                    }

                                    data["service_id"] =
                                        widget.sifarisType.id.toString();
                                    var selectedFile = documents
                                        .where((element) =>
                                            element.selectedFile != null)
                                        .toList();
                                    for (var i in selectedFile) {
                                      data[i.key!] =
                                          await MultipartFile.fromFile(
                                              i.selectedFile!.path);
                                    }

                                    for (String key in data.keys) {
                                      if (key.contains('address')) {
                                        data[key] = json.encode(data[key]);
                                      }
                                    }

                                    log(data.toString());
                                    BlocProvider.of<ApplySifarisBloc>(context)
                                        .add(SubmitSifarishEvent(body: data));
                                  }
                                  if (_isChecked.value == false) {
                                    showErrorToast(
                                        message: "Agree to conditions!");
                                  }
                                },
                              ).padBottom(
                                bottom: 20.h,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              } else if (state.status == SifarishFormStatus.failure)
                // ignore: curly_braces_in_flow_control_structures
                return ErrorViewWidget(onRetry: () {
                  BlocProvider.of<SifarishFormBloc>(context)
                    ..add(SifarishFormLoadingEvent())
                    ..add(FetchDynamicFormEvent(
                        id: widget.sifarisType.serviceTypeId.toString()));
                });
              else
                return Center(child: CircularProgressIndicator());
            },
          );
        },
      ),
    );
  }
}
