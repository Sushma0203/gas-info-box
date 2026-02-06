import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/dropdown_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/respond_suggestion_dto.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_respond_cubit.dart';

class ResponseStatus {
  final int id;
  final String name;
  ResponseStatus({
    required this.id,
    required this.name,
  });
}

class SuggestionRespondScreenArguments {
  final bool isFromSuggestion;
  final int? id;

  SuggestionRespondScreenArguments({
    this.isFromSuggestion = false,
    this.id,
  });
}

class SuggestionPlanningRespondScreen extends StatefulWidget {
  final SuggestionRespondScreenArguments? args;
  const SuggestionPlanningRespondScreen({super.key, this.args});

  @override
  State<SuggestionPlanningRespondScreen> createState() =>
      _SuggestionPlanningRespondScreenState();
}

class _SuggestionPlanningRespondScreenState
    extends State<SuggestionPlanningRespondScreen> {
  List<ResponseStatus> list = [
    ResponseStatus(id: 1, name: 'Pending'),
    ResponseStatus(id: 2, name: 'Incomplete'),
    ResponseStatus(id: 2, name: 'Hold'),
    ResponseStatus(id: 3, name: 'Forward'),
  ];
  final ValueNotifier<ResponseStatus?> _selectedStatus = ValueNotifier(null);
  final TextEditingController _remarkController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'प्रतिक्रिया दिनुहोस',
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: ScreenPadding(
            child: Column(
              children: [
                DropdownFieldWidget<ResponseStatus>(
                  labelText: 'Status',
                  mode: Mode.MENU,
                  validatorFunc: (p0) =>
                      FormValidator.fieldRequireValidator(p0?.name),
                  maxHeight: 400.h,
                  itemAsString: (p0) => p0?.name ?? '',
                  onChanged: (val) {
                    _selectedStatus.value = val;

                    // if (_selectedStatus.value?.toLowerCase() == 'forward') {
                    //   context.read<EmployeeListCubit>().fetchEmployee(
                    //         isToRefresh: true,
                    //       );
                    // }
                  },
                  items: list,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'टिप्पणीहरू',
                  hintText: 'आफ्नो टिप्पणी प्रविष्ट गर्नुहोस्',
                  controller: _remarkController,
                  maxLines: 4,
                  validator: FormValidator.fieldRequireValidator,
                ),
                20.verticalSpace,
                BlocBuilder<SuggestionRespondCubit, AbsNormalState>(
                  builder: (context, state) {
                    return ButtonWidget(
                      absStatus: state.absNormalStatus,
                      title: 'पेश गर्नुहोस्',
                      onTap: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context
                              .read<SuggestionRespondCubit>()
                              .respondSuggestion(
                                dto: RespondSuggestionDto(
                                    statusId:
                                        _selectedStatus.value?.id.toString(),
                                    remarks: _remarkController.text.trim(),
                                    suggestionId:
                                        widget.args?.id?.toString() ?? ''),
                              );
                        }
                      },
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
