import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/constants/app_constants.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/abs/abs_normal_state.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/get_house_land_info_sifarish/get_house_land_info_sifarish_cubit.dart';
import 'package:gas_flutter/feature/e_sifarish/service.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/custom_date_field.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/sthaniya_full_address_form.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/sthaniya_old_address_form.dart';

import '../../../core/constants/app_colors.dart';
import '../model/sifarish_form_module.dart';

enum DynamicFormEnum {
  textarea,
  select,
  select2,
  boolean,
  old_address,
  new_address,
  date,
  text,
}

DynamicFormEnum getSthaniyaFormInputType(String inputType) {
  for (var i in DynamicFormEnum.values) {
    if (i.toString().split('.')[1] == inputType) {
      return i;
    }
  }
  return DynamicFormEnum.textarea;
}

class SifarisDynamicFormElement extends StatefulWidget {
  final Fields field;
  final List<Fields> fieldList;
  final Map controllers;

  const SifarisDynamicFormElement({
    Key? key,
    required this.controllers,
    required this.field,
    required this.fieldList,
  }) : super(key: key);

  @override
  _DynamicFormElementState createState() => _DynamicFormElementState();
}

class _DynamicFormElementState extends State<SifarisDynamicFormElement> {
  final multiSelectController = TextEditingController();
  double sqft = 0.0;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final sthaniyaFormFields = getSthaniyaFormInputType(widget.field.type!);

    switch (sthaniyaFormFields) {
      case DynamicFormEnum.text:
        return TextFieldWidget(
          controller: (widget.field.initialValue?.isNotEmpty ?? false)
              ? null
              : widget.field.controller,
          initialValue: widget.field.initialValue,
          enabled: widget.field.enabled ?? true,
          validator: (widget.field.required ?? false)
              ? FormValidator.fieldRequireValidator
              : null,
          onChanged: (value) {
            widget.field.currentValue = value;
            setState(() {});
            log(widget.field.currentValue);
          },
          labelText: isEnglish ? widget.field.labelEn : widget.field.labelNp,
          hintText: isEnglish ? widget.field.labelEn : widget.field.labelNp,
        );
      case DynamicFormEnum.boolean:
        return DropdownFieldWidget<Options>(
          labelText: isEnglish
              ? widget.field.labelEn ?? ""
              : widget.field.labelNp ?? "",
          hintText: 'Select ',
          items: widget.field.options ?? [],
          itemAsString: (item) => item?.value,
          validatorFunc: widget.field.required ?? false
              ? (val) {
                  if (val == null) {
                    return 'Required';
                  }
                  return null;
                }
              : null,
          selectedItem: widget.field.currentValue,
          onChanged: (value) {
            widget.field.currentValue = value;
            setState(() {});
          },
        );

      case (DynamicFormEnum.select || DynamicFormEnum.select2):
        return BlocBuilder<GetHouseLandInfoSifarishCubit,
            GetHouseLandInfoSifarishState>(
          builder: (context, state) {
            return DropdownFieldWidget<Options>(
              labelText: isEnglish
                  ? widget.field.labelEn ?? "-"
                  : widget.field.labelNp ?? "-",
              items: widget.field.options ?? [],
              hintText: isEnglish
                  ? widget.field.labelEn ?? "-"
                  : widget.field.labelNp ?? "-",
              // validate: widget.field.required ?? false,
              validatorFunc: (widget.field.required ?? false)
                  ? (val) {
                      if (val == null) {
                        return 'Required';
                      }
                      return null;
                    }
                  : null,
              selectedItem: widget.field.currentValue,
              itemAsString: (items) => items?.value.toString() ?? '',
              onChanged: (value) {
                widget.field.currentValue = value;

                if (widget.field.key == 'land_measuring_unit_id' &&
                    state.landInfoState.absNormalStatus ==
                        AbsNormalStatus.success) {
                  LandUnitConversionServices unitConvert =
                      LandUnitConversionServices();

                  Fields landAreaField = widget.fieldList
                      .firstWhereOrNull((p0) => p0.key == 'area');

                  landAreaField.controller.text =
                      unitConvert.getLandAreaWithLandMeasuringUnit(
                    landMeasuringUnitId:
                        (widget.field.currentValue as Options).key,
                    sqft:
                        double.tryParse(state.landInfoState.data!.landArea!) ??
                            0,
                  );
                }
                if (widget.field.key == 'kitta_no') {
                  context.read<GetHouseLandInfoSifarishCubit>().fetchLandInfo(
                        kittaNo: int.parse(value?.value),
                      );
                } else if (widget.field.key == 'house_no') {
                  context.read<GetHouseLandInfoSifarishCubit>().fetchHouseInfo(
                        houseNo: value?.key,
                      );
                }
                setState(() {});
              },
            );
          },
        );

      case DynamicFormEnum.date:
        return CustomDateField(
          eidtable: widget.field.enabled ?? true,
          dateController: widget.controllers[widget.field.key],
          isAutoConversion: true,
          dateFormat: widget.field.format,
          labelText: isEnglish ? widget.field.labelEn! : widget.field.labelNp!,
          validate: widget.field.required ?? false,
          // triggeres when a date is selected and a converted Date is callbackeds
          onConvertedDate: (val) {
            // date picked by the user itself
            widget.field.currentValue =
                widget.field.format == AppConstants.adFormat
                    ? widget.controllers[widget.field.key].text
                    : widget.controllers[widget.field.key].text
                        .replaceAll("-", "/");
            widget.controllers.forEach((key, value) {
              String removedLast = key.substring(0, key.lastIndexOf("_"));
              String fieldKey =
                  widget.field.key!.substring(0, key.lastIndexOf("_"));
              if (removedLast == fieldKey && key != widget.field.key) {
                widget.controllers[key].text = val;
                // attaches current value for the key which is being converted from date converstion
                // widget.fieldList[key].currentValue =
                // widget.field.format == AppConstants.adFormat
                //     ? value
                //     : value.replaceAll("-", "/");
                widget.fieldList
                        .where((element) => element.key == key)
                        .firstOrNull
                        ?.currentValue =
                    widget.fieldList.any((element) => element.key == key)
                        ? val
                        : val.replaceAll("-", "/");
                setState(() {});
              }
            });
          },
          // triggeres only when user types
          onChanged: (value) {
            widget.field.currentValue =
                widget.field.format == AppConstants.adFormat
                    ? value
                    : value.replaceAll("-", "/");
            setState(() {});
          },
        );

      // case DynamicFormEnum.old_address:
      //   return SthaniyaOldAddressForm(
      //     field: widget.field,
      //   );
      case DynamicFormEnum.new_address:
        return SthaniyaNewAddressForm(
          field: widget.field,
        );

      case DynamicFormEnum.textarea:
        return ScreenPadding(
          child: TextFormField(
            maxLines: null,
            onChanged: (v) {
              widget.field.currentValue = v;
              setState(() {});
            },
            validator: (widget.field.required != null && widget.field.required!)
                ? (v) {
                    if (v == null) {
                      return 'Required';
                    }
                    return null;
                  }
                : null,
            decoration: InputDecoration(
              labelText:
                  isEnglish ? widget.field.labelEn : widget.field.labelNp,
              hintText: isEnglish ? widget.field.labelEn : widget.field.labelNp,
              filled: true,
              fillColor: AppColors.greyColor.lightModeColor.withAlpha(30),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(),
              disabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        );

      default:
        return Container(
          child: Text(
            widget.field.labelEn ?? "",
          ),
        );
    }
  }
}
