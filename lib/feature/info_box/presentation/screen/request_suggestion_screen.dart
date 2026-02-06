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
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/mixin/media/media_mixin.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_topic_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/request_suggestion_dto.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_request_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_topic_list_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class RequestSuggestionScreen extends StatefulWidget {
  const RequestSuggestionScreen({super.key});

  @override
  State<RequestSuggestionScreen> createState() =>
      _RequestSuggestionScreenState();
}

class _RequestSuggestionScreenState extends State<RequestSuggestionScreen>
    with MediaMixin {
  final _formKey = GlobalKey<FormState>();
  final RequestSuggestionDto _dto = RequestSuggestionDto();
  // final List<SuggestionTopic> _suggestionTopics = [
  //   const SuggestionTopic(id: '1', name: 'Road Maintenance'),
  //   const SuggestionTopic(id: '2', name: 'Waste Management'),
  //   const SuggestionTopic(id: '3', name: 'Public Transportation'),
  //   const SuggestionTopic(id: '4', name: 'Water Supply Issues'),
  //   const SuggestionTopic(id: '5', name: 'Street Lighting'),
  //   const SuggestionTopic(id: '6', name: 'Park and Recreation Facilities'),
  //   const SuggestionTopic(id: '7', name: 'Building Permits'),
  //   const SuggestionTopic(id: '8', name: 'Noise Complaints'),
  //   const SuggestionTopic(id: '9', name: 'Environmental Concerns'),
  //   const SuggestionTopic(id: '10', name: 'Community Events'),
  // ];
  @override
  void initState() {
    getIt<SuggestionTopicListCubit>().fetchSuggestionList();
    _dto.suggestedByMobile =
        getIt<MyProfileCubit>().state.myProfileState.data?.mobileNo;
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FEFF),
      appBar: AppbarWidget(
        title: 'नगरपालिकालाई सल्लाहा सुझाव पठाउनुहोस',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              InfoViewWidget(
                maxLines: 6,
                msg:
                    'नगर विकासका लागि नीति, नियम, पूर्वाधार निर्माण तथा अन्य कार्यहरूमा तपाईंका सल्लाहा सुझावहरू पठाउनुहोस्। ती सुझावहरूलाई गम्भीरतापूर्वक विचार गरी हामी आगामी योजनाहरू अघि बढाउनेछौं',
              ),
              10.verticalSpace,
              BlocBuilder<SuggestionTopicListCubit,
                  AbsPaginationState<List<SuggestionTopicDao>>>(
                builder: (context, state) {
                  return DropdownFieldWidget<SuggestionTopicDao>(
                    labelText: 'सल्लाह /सुझाब प्रकार:',
                    items: state.data ?? [],
                    hintText: 'सल्लाह /सुझाब प्रकार चयन गर्नुहोस्।',
                    itemAsString: (item) =>
                        (isEnglish ? item?.nameEn : item?.nameNe) ?? '',
                    onChanged: (value) {
                      _dto.suggestionTopicId = value?.id.toString();
                    },
                    validatorFunc: (value) {
                      if (value == null) {
                        return 'कृपया सल्लाह /सुझाब प्रकार चयन गर्नुहोस्।';
                      }
                      return null;
                    },
                  );
                },
              ),
              10.verticalSpace,
              _buildTextField(
                label: 'शिर्षक:',
                onChanged: (value) => _dto.suggestedByName = value,
              ),
              10.verticalSpace,

              _buildTextField(
                maxLines: 4,
                label: 'थप विस्तृत विवरण:',
                onChanged: (value) => _dto.remarks = value,
              ),
              10.verticalSpace,
              _buildTextField(
                enabled: _dto.suggestedByMobile == null,
                initialValue:
                    getIt<MyProfileCubit>().state.myProfileState.data?.mobileNo,
                label: 'सम्पर्क नम्बर',
                onChanged: (value) => _dto.suggestedByMobile = value,
                keyboardType: TextInputType.phone,
              ),

              // _buildTextField(
              //   label: 'Document Upload',
              //   onChanged: (value) => _dto.documentUpload = value,
              // ),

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
                description:
                    'सल्लाहा सुझावसँग सम्बन्धित कागजात हरु अपलोड गर्नुहोस',
                title: 'थप फाइल/फोटो अपलोड (ऐच्छिक):',
                // description: '.थप फाइल/फोटो अपलोड (ऐच्छिक):',
                onTap: () async {
                  await pickMedia(isVideoSelection: false);

                  _dto.documentUpload = selectedMedia.value;
                },
              ),
              10.verticalSpace,
              const SizedBox(height: 20),
              BlocBuilder<SuggestionRequestCubit, AbsNormalState>(
                builder: (context, state) {
                  return ButtonWidget(
                    absStatus: state.absNormalStatus,
                    title: 'पेश गर्नुहोस्',
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<SuggestionRequestCubit>().requestPlanning(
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
    );
  }

  Widget _buildTextField({
    required String label,
    required ValueChanged<String> onChanged,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? initialValue,
    bool enabled = true,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFieldWidget(
        keyboardType: keyboardType,
        labelText: label,
        enabled: enabled,
        initialValue: initialValue,
        maxLines: maxLines,
        maxLength: keyboardType == TextInputType.phone ? 10 : null,
        onChanged: (val) {
          onChanged(val ?? '');
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }
}
