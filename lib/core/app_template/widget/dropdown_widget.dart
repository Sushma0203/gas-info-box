import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

// ignore: must_be_immutable
class CustomDropdownWidget<T> extends StatefulWidget {
  CustomDropdownWidget({
    Key? key,
    required this.dropdownValue,
    required this.filterList,
    required this.onPressed,
    this.minWidth,
    this.hintText,
    this.showSelected = false,
    this.initialSelectedValue,
    this.labelText,
    this.icon = const Icon(
      Icons.more_vert,
    ),
    this.isIconButton = false,
  }) : super(key: key);

  /// If isIconButton is false then this is required
  T dropdownValue;

  List<T> filterList;

  void Function(T?) onPressed;

  /// min width is isIconButton is false. Defaults to 0.0
  double? minWidth;

  /// to show selected item
  bool showSelected;

  /// Icon for dropdown button is isIconButton is true.
  Widget icon;

  /// Display default drop down with text if false. Defaults to true
  bool isIconButton;

  T? hintText;

  String? labelText;

  String? initialSelectedValue;

  @override
  State<CustomDropdownWidget<T>> createState() =>
      _CustomDropdownWidgetState<T>();
}

class _CustomDropdownWidgetState<T> extends State<CustomDropdownWidget<T>> {
  final ValueNotifier<String?> _selectedItem = ValueNotifier<String?>(null);
  @override
  void initState() {
    if (widget.initialSelectedValue != null) {
      _selectedItem.value = widget.initialSelectedValue;
    }
    super.initState();
  }

  @override
  void didUpdateWidget(covariant CustomDropdownWidget<T> oldWidget) {
    if (oldWidget.initialSelectedValue != widget.initialSelectedValue) {
      _selectedItem.value = widget.initialSelectedValue;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.labelText != null) ...{
          TextWidget(
            widget.labelText ?? '',
          ),
          10.verticalSpace,
        },
        DropdownButtonHideUnderline(
          child: ButtonTheme(
            alignedDropdown: false,
            child: DropdownButton2<T>(
              dropdownStyleData: DropdownStyleData(
                maxHeight: 200,
                offset: const Offset(0, 0),
                width: 150.w,
                decoration: BoxDecoration(
                  border: Border.all(color: Theme.of(context).dividerColor),
                  color: Theme.of(context).scaffoldBackgroundColor,
                ),
                scrollbarTheme: ScrollbarThemeData(
                  radius: const Radius.circular(10),
                  thickness: WidgetStateProperty.all<double>(6),
                  thumbVisibility: WidgetStateProperty.all<bool>(true),
                ),
              ),

              isExpanded: true,
              // dropdownWidth: 150.w,
              isDense: true,
              customButton: widget.isIconButton
                  ? widget.icon
                  : Container(
                      constraints: BoxConstraints(
                        minWidth: widget.minWidth ?? 0.0,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: getColorByTheme(
                          context: context,
                          colorClass: AppColors.whiteColor,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 5.0, horizontal: 10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextWidget(
                            widget.dropdownValue.toString(),
                            color: AppColors.whiteColor,
                          ),
                          const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                          )
                        ],
                      ),
                    ),
              items: widget.filterList
                  .map((item) => DropdownMenuItem<T>(
                        value: item,
                        child: widget.showSelected
                            ? ValueListenableBuilder<String?>(
                                valueListenable: _selectedItem,
                                builder: (_, selectedItem, __) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextWidget(
                                        item.toString(),
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? AppColors.whiteColor
                                            : AppColors.blackColor,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const Spacer(),
                                      if (widget.showSelected &&
                                          (selectedItem != null &&
                                              selectedItem ==
                                                  item.toString())) ...{
                                        const Icon(Icons.check)
                                      }
                                    ],
                                  );
                                })
                            : TextWidget(
                                item.toString(),
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? AppColors.whiteColor
                                    : AppColors.blackColor,
                                overflow: TextOverflow.ellipsis,
                              ),
                      ))
                  .toList(),
              value: widget.dropdownValue ?? widget.hintText,

              onChanged: (item) {
                widget.onPressed(item);
                _selectedItem.value = item.toString();
              },

              menuItemStyleData: MenuItemStyleData(
                height: 40.h,
                padding: const EdgeInsets.only(left: 14, right: 14),
              ),
              enableFeedback: true,
            ),
          ),
        ),
      ],
    );
  }
}
