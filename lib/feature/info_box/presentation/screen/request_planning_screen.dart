import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/info_message/info_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/media_preview_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/mixin/media/media_mixin.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_ward_cubit.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/program_level_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/service_area_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/request_planning_dto.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_request_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/program_level_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/service_area_list_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class RequestPlanningScreen extends StatefulWidget {
  const RequestPlanningScreen({super.key});

  @override
  State<RequestPlanningScreen> createState() => _RequestPlanningScreenState();
}

class _RequestPlanningScreenState extends State<RequestPlanningScreen>
    with MediaMixin {
  final _formKey = GlobalKey<FormState>();
  final RequestPlanningDto _dto = RequestPlanningDto();

  @override
  void initState() {
    // TODO: implement initState

    context.read<DoitWardCubit>().fetchWardList();
    getIt<ServiceAreaListCubit>().fetchServiceAreaList();
    getIt<ProgramLevelListCubit>().fetchProgramList();
    _dto.mobileNo = getIt<MyProfileCubit>().state.myProfileState.data?.mobileNo;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FEFF),
      appBar: AppbarWidget(
        title: 'योजना अनुरोध गर्नुहोस्',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                InfoViewWidget(
                  maxLines: 6,
                  msg:
                      'गोकर्णेश्वर नगरपालिकाको विकासका लागि तपाईंको योजना प्रस्तावहरू आवश्यक विवरणसहित पठाउनुहुन अनुरोध गरिन्छ।',
                ),
                10.verticalSpace,
                BlocBuilder<DoitWardCubit, AbsNormalState<List<WardDao>>>(
                  builder: (context, state) {
                    return DropdownFieldWidget<WardDao>(
                      itemAsString: (p0) => p0?.wardNo.toString() ?? '',
                      labelText: 'वडा नं',
                      hintText: 'वडा नं चयन गर्नुहोस्',
                      selectedItem:
                          state.absNormalStatus == AbsNormalStatus.success
                              ? state.data?.firstWhereOrNull(
                                  (element) =>
                                      element.wardNo.toString() == _dto.wardNo,
                                )
                              : null,
                      items: state.absNormalStatus == AbsNormalStatus.success
                          ? state.data ?? []
                          : [],
                      onChanged: (value) => setState(
                        () => _dto.wardNo = value?.wardNo.toString(),
                      ),
                    );
                  },
                ),
                10.verticalSpace,
                TextFieldWidget(
                  hintText: 'योजना सञ्चालन हुने ठेगाना लेख्नुहोस्',
                  labelText: 'योजना सञ्चालन हुने ठेगाना',
                  onChanged: (value) => _dto.yojanaAddress = value,
                ),
                10.verticalSpace,
                BlocBuilder<ServiceAreaListCubit,
                    AbsPaginationState<List<ServiceAreaDao>>>(
                  builder: (context, state) {
                    return DropdownFieldWidget<ServiceAreaDao>(
                      itemAsString: (p0) =>
                          (isEnglish
                              ? p0?.nameEn.toString()
                              : p0?.nameNe.toString()) ??
                          '',
                      hintText: 'सेवा क्षेत्र चयन गर्नुहोस्',
                      selectedItem: state.absNormalStatus ==
                              AbsNormalStatus.success
                          ? state.data?.firstWhereOrNull(
                              (element) =>
                                  element.id.toString() == _dto.serviceAreaId,
                            )
                          : null,
                      labelText: 'सेवा क्षेत्र',
                      items: state.data ?? [],
                      onChanged: (value) => setState(
                        () => _dto.serviceAreaId = value?.id.toString(),
                      ),
                    );
                  },
                ),
                10.verticalSpace,
                BlocBuilder<ProgramLevelListCubit,
                    AbsPaginationState<List<ProgramLevelDao>>>(
                  builder: (context, state) {
                    return DropdownFieldWidget<ProgramLevelDao>(
                      itemAsString: (p0) =>
                          (isEnglish ? p0?.nameEn : p0?.nameNe) ?? '',
                      selectedItem: state.absNormalStatus ==
                              AbsNormalStatus.success
                          ? state.data?.firstWhereOrNull(
                              (element) =>
                                  element.id.toString() == _dto.programLevelId,
                            )
                          : null,
                      labelText: 'कार्यक्रम स्तर',
                      items: state.data ?? [],
                      hintText: 'कार्यक्रम स्तर चयन गर्नुहोस्',
                      onChanged: (value) => setState(
                        () => _dto.programLevelId = value?.id.toString(),
                      ),
                    );
                  },
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'योजना बाट प्रत्यक्ष लाभ हुनेको विवरण',
                  hintText: 'विवरण लेख्नुहोस्',
                  onChanged: (value) => _dto.beneficiaryList = value,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'यस योजनासँग सम्बन्धित तथ्य र सिफारिस विवरण',
                  onChanged: (value) => _dto.sifarisDescription = value,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'योजना सञ्चालन गर्दा लाग्ने अनुमानित बजेट',
                  keyboardType: TextInputType.number,
                  onChanged: (value) => _dto.budget = value,
                ),
                10.verticalSpace,
                DropdownFieldWidget<String>(
                  selectedItem: _dto.isOldYojana,
                  labelText: 'यो योजना पुरानो हो?',
                  items: ['yes', 'no'],
                  itemAsString: (p0) => p0.toString(),
                  onChanged: (value) =>
                      setState(() => _dto.isOldYojana = value),
                ),
                10.verticalSpace,
                TextFieldWidget(
                    labelText: 'सम्पर्क नम्बर',
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    onChanged: (value) => _dto.mobileNo = value,
                    initialValue: getIt<MyProfileCubit>()
                        .state
                        .myProfileState
                        .data
                        ?.mobileNo,
                    enabled: _dto.mobileNo == null),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'योजना विस्तृत विवरण',
                  maxLines: 3,
                  onChanged: (value) => _dto.yojanaDescription = value,
                ),
                10.verticalSpace,
                ValueListenableBuilder(
                    valueListenable: selectedMedia,
                    builder: (context, media, child) {
                      return MediaPreviewWidget(
                          mediaModel: media != null
                              ? MediaModel(
                                  filePath: media.path,
                                )
                              : null,
                          onRemove: () {
                            selectedMedia.value = null;
                            _dto.documentUpload = null;
                          });
                    }),
                FancyUploadAttachmentWidget(
                  description: 'फाइल अपलोड: PDF, JPG, DOC',
                  title: 'योजनासँग सम्बन्धित डकुमेन्ट अपलोड गर्नुहोस् ',
                  onTap: () async {
                    await pickMedia(isVideoSelection: false);

                    _dto.documentUpload = selectedMedia.value;
                  },
                ),
                10.verticalSpace,
                BlocBuilder<PlanningRequestCubit, AbsNormalState>(
                  builder: (context, state) {
                    return ButtonWidget(
                      absStatus: state.absNormalStatus,
                      title: 'पेश गर्नुहोस्',
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<PlanningRequestCubit>().requestPlanning(
                                dto: _dto,
                              );

                          // Handle form submission
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
