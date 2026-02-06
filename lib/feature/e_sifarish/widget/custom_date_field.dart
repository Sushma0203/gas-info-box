import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/app_constants.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/date_picker_utils.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart' as picker;

// ignore: must_be_immutable
class CustomDateField extends StatefulWidget {
  final TextEditingController? dateController;
  final String labelText;
  final String? dateFormat;
  final Function(String convertedVal)? onConvertedDate;
  final bool eidtable;
  bool isAutoConversion;
  final bool validate;
  final TextStyle? labelStyle;
  final Function(String)? validator;
  final Function(String string)? onChanged;
  final double? borderRadius;
  final Function(String val)? pickedDate;
  final Color? borderColor;
  final double? borderWidth;
  final FocusNode? focusNode;
  final Function()? onTextFieldTap;
  final Function()? onCalendarTap;
  CustomDateField({
    this.dateController,
    required this.labelText,
    this.dateFormat,
    this.validator,
    this.pickedDate,
    this.isAutoConversion = false,
    this.onConvertedDate,
    this.eidtable = true,
    this.validate = true,
    this.onChanged,
    this.labelStyle,
    this.borderRadius,
    this.borderColor,
    this.borderWidth,
    this.focusNode,
    this.onTextFieldTap,
    this.onCalendarTap,
  });
  @override
  _CustomDateFieldState createState() => _CustomDateFieldState();
}

class _CustomDateFieldState extends State<CustomDateField> {
  var admaskFormatter = new MaskTextInputFormatter(
      mask: '####-##-##', filter: {"#": RegExp(r'[0-9]')});
  var bsMaskFormater = new MaskTextInputFormatter(
      mask: '####/##/##', filter: {"#": RegExp(r'[0-9]')});

  TextEditingController _datecontroller = TextEditingController();

  picker.NepaliDateTime? _selectedNpDateTime;
  DateTime? _selectedEnDateTime;

  @override
  void initState() {
    _datecontroller = widget.dateController ?? TextEditingController();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Text(
            widget.validate ? "${widget.labelText}" : widget.labelText,
            style: widget.labelStyle ??
                Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13.sp,
                      color: widget.validate
                          ? AppColors.primaryColor.lightModeColor
                          : AppColors.darkGreyColor.lightModeColor,
                      // Theme.of(context).brightness == Brightness.dark
                      //     ? AppColors.lightGreyColor
                      //     : AppColors.darkGreyColor,
                    ),
          ),
        ),
        TextFormField(
          readOnly: true,

          /// disabled textfield for ontap function
          onTap: widget.onTextFieldTap ??
              () async {
                if (widget.isAutoConversion) {
                  adBsConverter();
                } else {
                  picker.NepaliDateTime? _date =
                      await DatePickerUtils.showNepaliDatePicker(
                          context: context, initialDate: _selectedNpDateTime);
                  if (_date != null) {
                    _datecontroller.text =
                        DateFormat('yyyy/MM/dd').format(_date).toString();
                    widget.onChanged != null
                        ? widget.onChanged!(_datecontroller.text)
                        : null;
                  }
                }
              },
          focusNode: widget.focusNode,
          controller: _datecontroller,
          enabled: widget.eidtable,
          keyboardType: TextInputType.number,
          onEditingComplete: widget.isAutoConversion
              ? () {
                  adBsConverter(isFromEdit: true);
                  FocusScope.of(context).unfocus();
                }
              : null,
          decoration: InputDecoration(
            // labelText: widget.labelText,
            suffixIcon: IconButton(
              onPressed: widget.onCalendarTap ??
                  () async {
                    if (widget.isAutoConversion) {
                      adBsConverter();
                    } else {
                      picker.NepaliDateTime? _date =
                          await DatePickerUtils.showNepaliDatePicker(
                              context: context,
                              initialDate: _selectedNpDateTime);
                      if (_date != null) {
                        _datecontroller.text =
                            DateFormat('yyyy/MM/dd').format(_date).toString();
                        widget.onChanged != null
                            ? widget.onChanged!(_datecontroller.text)
                            : null;
                      }
                    }
                  },
              icon: Icon(
                Icons.calendar_month_outlined,
              ),
            ),
            hintText: "YYYY-MM-DD",
            hintStyle: TextStyle(
                color: AppColors.greyColor.lightModeColor, fontSize: 12.sp),
            filled: false,
            fillColor: AppColors.greyColor.lightModeColor.withAlpha(30),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: widget.borderWidth ?? 1.r,
                color: widget.borderColor ?? Colors.grey.withOpacity(0.5),
              ),
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? 4.r,
              ),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                width: widget.borderWidth ?? 1.r,
                color: widget.borderColor ?? Colors.grey.withOpacity(0.5),
              ),
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? 4.r,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: widget.borderWidth ?? 1.r,
                color: widget.borderColor ??
                    AppColors.primaryColor.lightModeColor.withOpacity(0.5),
              ),
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? 4.r,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: widget.borderWidth ?? 1.r,
                color: widget.borderColor ?? Colors.grey.withOpacity(0.5),
              ),
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? 4.r,
              ),
            ),
          ),
          inputFormatters: [
            widget.dateFormat == AppConstants.bsFormat
                ? bsMaskFormater
                : admaskFormatter
          ],
          validator: (v) {
            if (widget.validate) {
              if (v!.isEmpty) {
                return 'Required';
              } else if (v.length < 10) {
                return "Enter valid date";
              }
              if (widget.validator != null) {
                return widget.validator!(v);
              }
            }
            return null;
          },
          onChanged: (v) {
            if (widget.onChanged != null) widget.onChanged!(v);
          },
        ),
      ],
    );
  }

  void adBsConverter({bool isFromEdit = false, String? val}) async {
    switch (widget.dateFormat) {
      case AppConstants.adFormat:
        if (!isFromEdit) {
          _selectedEnDateTime = await DatePickerUtils.showCustomDatePicker(
            context: context,
            initialSelectedDate: _selectedEnDateTime,
          );
          if (_selectedEnDateTime == null) {
            widget.dateController?.clear();
            _selectedEnDateTime = DateTime.now();
          }
          widget.dateController?.text =
              (_selectedEnDateTime.toString().split(' ').firstOrNull ?? '');
        }

        if (widget.onConvertedDate != null) {
          DateTime et = DateTime.parse(widget.dateController?.text ?? '');
          DateTime convDate = et.toNepaliDateTime();
          String formatDate = DateFormat('yyyy/MM/dd').format(convDate);
          widget.onConvertedDate!(formatDate);
        }
        break;

      case AppConstants.bsFormat:
        if (!isFromEdit) {
          _selectedNpDateTime = await DatePickerUtils.showNepaliDatePicker(
              context: context, initialDate: _selectedNpDateTime);
          if (_selectedNpDateTime == null) {
            _selectedNpDateTime = picker.NepaliDateTime.now();
          }
          widget.dateController?.text =
              (_selectedNpDateTime.toString().split(' ').firstOrNull)
                      ?.replaceAll('-', '/') ??
                  '';
        }
        List<String> date = widget.dateController!.text.split('/');
        _selectedNpDateTime = picker.NepaliDateTime(
          int.parse(date[0]),
          int.parse(date[1]),
          int.parse(date[2]),
        );
        if (widget.onConvertedDate != null) {
          DateTime conDate = _selectedNpDateTime!.toDateTime();
          String date = DateFormat('yyyy-MM-dd').format(conDate);
          widget.onConvertedDate!(date);
        }

        break;

      default:
    }
  }
}
