import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import '../bloc/filter_sifaris/filter_sifaris_bloc.dart';
import '../bloc/sifaris_info/sifarish_info_bloc.dart';
import '../bloc/sifarish_list/sifaris_list_bloc.dart';
import '../model/filter_sifaris_model.dart';
import '../model/sifaris_info_model.dart';

class FilterSifarisBottomSheet extends StatefulWidget {
  const FilterSifarisBottomSheet({super.key});

  @override
  State<FilterSifarisBottomSheet> createState() =>
      _FilterSifarisBottomSheetState();
}

class _FilterSifarisBottomSheetState extends State<FilterSifarisBottomSheet> {
  final TextEditingController _fromDateOfRegistration = TextEditingController();
  final ValueNotifier<SifarisInfoModel> _selectedSifaris =
      ValueNotifier(SifarisInfoModel());
  final TextEditingController _byDateOfRegistration = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    fillInitialData();
    checkStateAndFetch();
  }

  void fillInitialData() {
    FilterSifarisModel? filterSifarisModel =
        getIt<FilterSifarisBloc>().state.filterModel;
    if (filterSifarisModel != null) {
      _fromDateOfRegistration.text =
          filterSifarisModel.fromDateOfRegistration ?? '';
      _byDateOfRegistration.text = filterSifarisModel.byDateOfRegistraion ?? '';
      _selectedSifaris.value =
          filterSifarisModel.sifarisType ?? SifarisInfoModel();
    }
  }

  void checkStateAndFetch() {
    if (getIt<SifarishInfoBloc>().state.status != SifarishInfoStatus.success) {
      getIt<SifarishInfoBloc>().add(FetchSifarishInfoEvent());
    }
  }

  int getDateTimeDifference(String date1, String date2) {
    DateTime dateTime1 = DateTime.parse(date1);
    DateTime dateTime2 = DateTime.parse(date2);

    Duration difference = dateTime2.difference(dateTime1);
    return difference.inDays;
  }

  void submit() {
    bool isFilterEmpty = _fromDateOfRegistration.text.isEmpty &&
        _byDateOfRegistration.text.isEmpty &&
        _selectedSifaris.value.id == null;

    if (!isFilterEmpty) {
      if (_fromDateOfRegistration.text.isNotEmpty &&
          _byDateOfRegistration.text.isNotEmpty) {
        int differenceDay = getDateTimeDifference(
          _fromDateOfRegistration.text,
          _byDateOfRegistration.text,
        );

        if (differenceDay < 0) {
          showErrorToast(
            message:
                'From date of registration must be lesser than by date of registration',
          );
        } else {
          _fillModelAndApply();
        }
      } else {
        _fillModelAndApply();
      }
    } else {
      showErrorToast(
        message: 'Please select at least one filter',
      );
    }
  }

  _fillModelAndApply() {
    FilterSifarisModel filterModel = FilterSifarisModel(
      fromDateOfRegistration: _fromDateOfRegistration.text,
      byDateOfRegistraion: _byDateOfRegistration.text,
      sifarisType: _selectedSifaris.value,
    );

    getIt<FilterSifarisBloc>().add(ApplySifarishFilterEvent(
      filterModel: filterModel,
    ));
    Navigator.pop(context);
  }

  void _reset() {
    _byDateOfRegistration.clear();
    _fromDateOfRegistration.clear();
    _selectedSifaris.value = SifarisInfoModel();
    if (getIt<FilterSifarisBloc>().isFilterApplied) {
      BlocProvider.of<SifarisListBloc>(context)
        ..add(LoadingEvent())
        ..add(FetchSifarishEvent(status: ''));
      getIt<FilterSifarisBloc>().add(
        ResetSifarishFilterEvent(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenPadding(
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  35.horizontalSpace,
                  TextWidget(
                    'Filter',
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Icon(
                      Icons.clear,
                      size: 25.sp,
                      color: AppColors.blackColor.lightModeColor,
                    ),
                  ),
                ],
              ),
              20.verticalSpace,
              // Row(
              //   children: [
              //     Expanded(
              //       child: _buildLabelAndTextField(
              //         controller: _fromDateOfRegistration,
              //         label: 'From Date of Registration',
              //       ),
              //     ),
              //     15.horizontalSpace,
              //     Expanded(
              //       child: _buildLabelAndTextField(
              //         controller: _byDateOfRegistration,
              //         label: 'By Date of Registration',
              //       ),
              //     ),
              //   ],
              // ),
              20.verticalSpace,
              BlocBuilder<SifarishInfoBloc, SifarishInfoImp>(
                builder: (context, state) {
                  return ValueListenableBuilder(
                    valueListenable: _selectedSifaris,
                    builder: (context, localbodies, _) {
                      return DropdownFieldWidget<SifarisInfoModel>(
                        items: state.sifarisInfoModel,
                        selectedItem: localbodies,
                        showSearchBox: true,
                        onChanged: (value) {
                          _selectedSifaris.value = value!;
                        },
                        itemAsString: (item) =>
                            (item?.nameNp ?? "") +
                            (item?.nameEn != null ? "(${item?.nameEn})" : ""),
                        labelText: 'Sifaris',
                      );
                    },
                  );
                },
              ),
              20.verticalSpace,
              _buildApplyFilterButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildApplyFilterButtons() {
    return Row(
      children: [
        Expanded(
          child: ButtonWidget(
            title: 'Reset',
            bgColor: AppColors.whiteColor,
            fontColor: AppColors.primaryColor,
            // border: Border.all(
            //   color: AppColors.primaryColor,
            // ),
            borderRadius: BorderRadius.circular(8.r),
            padding: EdgeInsets.symmetric(
              vertical: 10.h,
            ),
            onTap: () {
              _reset();
            },
          ),
        ),
        20.horizontalSpace,
        Expanded(
          child: ButtonWidget(
            title: 'Submit',
            borderRadius: BorderRadius.circular(8.r),
            padding: EdgeInsets.symmetric(
              vertical: 10.h,
            ),
            onTap: () {
              submit();
            },
          ),
        ),
      ],
    );
  }

  // Widget _buildLabelAndTextField({
  //   required String label,
  //   required TextEditingController controller,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         label,
  //         style: Theme.of(context).textTheme.bodySmall!.copyWith(
  //               color: AppColors.darkGreyColor.lightModeColor,
  //               fontSize: 13.sp,
  //             ),
  //       ),
  //       8.verticalSpace,
  //       TextFieldWidget(
  //         readOnly: true,
  //         hintText: 'YYYY-MM-DD',
  //         validator: FormValidator.fieldRequireValidator,
  //         keyboardType: TextInputType.number,
  //         controller: controller,
  //         suffixIcon: InkWell(
  //           onTap: () async {
  //             picker.showCupertinoDatePicker(
  //               context: context,
  //               initialDate: NepaliDateTime.now(),
  //               firstDate: NepaliDateTime(2000),
  //               lastDate: NepaliDateTime.now(),
  //               language: Language.nepali,
  //               onDateChanged: (newDate) {
  //                 controller.text = newDate.toString().split(' ').first;
  //               },
  //             );
  //           },
  //           child: Padding(
  //             padding: EdgeInsets.all(9.h),
  //             child: SvgPicture.asset(
  //               AppAssets.calenderIcon,
  //             ),
  //           ),
  //         ),
  //         onChanged: (val) {
  //           controller.value = controller.value.copyWith(
  //             text: val,
  //             selection: TextSelection.collapsed(offset: val!.length),
  //           );
  //         },
  //       ),
  //     ],
  //   );
  // }
}
