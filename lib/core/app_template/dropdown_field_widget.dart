import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/input_decoration.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';

class DropdownFieldWidget<T> extends StatefulWidget {
  const DropdownFieldWidget({
    Key? key,
    this.maxHeight,
    this.showSearchBox = true,
    this.mode = Mode.DIALOG,
    this.selectedItem,
    this.labelText,
    this.hintText,
    this.searchMaxLength,
    this.popupTitle = "",
    this.searchHintText = "",
    required this.onChanged,
    required this.items,
    required this.itemAsString,
    this.keyboardType = TextInputType.text,
    this.isError = false,
    this.validatorFunc,
    this.hintStyle,
    this.enabled = true,
    this.prefixIcon,
  }) : super(key: key);

  final double? maxHeight;
  final bool showSearchBox;
  final Mode mode;
  final T? selectedItem;
  final String? labelText;
  final String? hintText;
  final TextStyle? hintStyle;
  final int? searchMaxLength;
  final String? popupTitle;
  final String? searchHintText;
  final void Function(T?)? onChanged;
  final List<T> items;
  final String Function(T?)? itemAsString;
  final TextInputType keyboardType;
  final bool isError;
  final String? Function(T?)? validatorFunc;
  final bool enabled;
  final Widget? prefixIcon;

  @override
  State<DropdownFieldWidget<T>> createState() => _DropdownFieldWidgetState<T>();
}

class _DropdownFieldWidgetState<T> extends State<DropdownFieldWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: TextWidget(
              '${widget.labelText!}:',
              color: AppColors.primaryColor,
              textType: TextTypeConstants.custom,
              textOptions: TextOptions(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        DropdownSearch<T>(
          popupProps: widget.mode == Mode.MENU
              ? PopupProps<T>.menu(
                  title:
                      widget.popupTitle != null && widget.popupTitle!.isNotEmpty
                          ? TextWidget(
                              widget.popupTitle ?? "",
                            )
                          : const SizedBox.shrink(),
                  showSearchBox: widget.showSearchBox,
                  searchFieldProps: TextFieldProps(
                      autofocus: true,
                      decoration: inputDecoration(
                        context: context,
                      ).copyWith(
                        hintStyle: widget.hintStyle,
                      )),
                  showSelectedItems: true,
                  constraints: BoxConstraints(
                    maxHeight: widget.maxHeight ??
                        MediaQuery.of(context).size.height * 0.5,
                  ),
                  itemBuilder: (context, item, isSelected) {
                    return Container(
                      color: getColorByTheme(
                        context: context,
                        colorClass: AppColors.whiteColor,
                      ),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 10.h),
                              child: TextWidget(
                                  widget.itemAsString != null
                                      ? widget.itemAsString!(item)
                                      : '',
                                  textType: TextTypeConstants.custom,
                                  textOptions: TextOptions(fontSize: 13.sp)),
                            ),
                            if (widget.items.last != item)
                              Divider(
                                color: getColorByTheme(
                                  context: context,
                                  colorClass: AppColors.blackColor,
                                ),
                                thickness: 0.1,
                              ),
                          ]),
                    );
                  },
                )
              : widget.mode == Mode.DIALOG
                  ? PopupProps<T>.dialog(
                      title: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          widget.popupTitle ?? "",
                        ),
                      ),
                      showSearchBox: widget.showSearchBox,
                      searchFieldProps: TextFieldProps(
                        autofocus: false,
                        enableSuggestions: true,
                        textInputAction: TextInputAction.search,
                        autocorrect: false,
                        decoration: inputDecoration(context: context).copyWith(
                          hintText: widget.searchHintText,
                          hintStyle: Theme.of(NavigationService
                                  .navigatorKey.currentContext!)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                                color: getColorByTheme(
                                  context: context,
                                  colorClass: AppColors.greyShadeColor,
                                ),
                              ),
                        ),
                      ),
                      dialogProps: const DialogProps(),
                      showSelectedItems: true,
                      // constraints:
                      //     BoxConstraints(maxHeight: maxHeight ?? .6.sh),
                    )
                  : widget.mode == Mode.BOTTOM_SHEET
                      ? PopupProps<T>.bottomSheet(
                          title: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              widget.popupTitle ?? "",
                              style: Theme.of(NavigationService
                                      .navigatorKey.currentContext!)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                      color: getColorByTheme(
                                    context: context,
                                    colorClass: AppColors.blackColor,
                                  )),
                            ),
                          ),
                          showSearchBox: widget.showSearchBox,
                          searchFieldProps: const TextFieldProps(
                            autofocus: true,
                            enableSuggestions: true,
                            autocorrect: false,
                          ),
                          showSelectedItems: true,
                          constraints: BoxConstraints(
                              maxHeight: widget.maxHeight ?? .6.sh),
                        )
                      : widget.mode == Mode.MODAL_BOTTOM_SHEET
                          ? PopupProps<T>.bottomSheet(
                              title: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  widget.popupTitle ?? "",
                                  style: Theme.of(NavigationService
                                          .navigatorKey.currentContext!)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          color: getColorByTheme(
                                        context: context,
                                        colorClass: AppColors.blackColor,
                                      )),
                                ),
                              ),
                              showSearchBox: widget.showSearchBox,
                              searchFieldProps: const TextFieldProps(
                                autofocus: true,
                              ),
                              showSelectedItems: true,
                              constraints: BoxConstraints(
                                  maxHeight: widget.maxHeight ?? .6.sh),
                            )
                          : PopupProps<T>.menu(
                              title: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  widget.popupTitle ?? "",
                                  style: Theme.of(NavigationService
                                          .navigatorKey.currentContext!)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          color: getColorByTheme(
                                        context: context,
                                        colorClass: AppColors.blackColor,
                                      )),
                                ),
                              ),
                              searchFieldProps: const TextFieldProps(
                                autofocus: true,
                              ),
                              showSearchBox: widget.showSearchBox,
                            ),
          selectedItem: widget.selectedItem,
          autoValidateMode: AutovalidateMode.onUserInteraction,
          dropdownDecoratorProps: DropDownDecoratorProps(
            dropdownSearchDecoration: !widget.isError
                ? inputDecoration(context: context).copyWith(
                    hintText: widget.hintText,
                    prefixIcon: widget.prefixIcon,
                    hintStyle: widget.hintStyle ??
                        Theme.of(context).textTheme.bodyLarge,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        // color:
                        //     AppColors.greyColor.lightModeColor.withOpacity(0.5),

                        color: AppColors.newborderColor.lightModeColor,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color:
                            AppColors.greyColor.lightModeColor.withOpacity(0.5),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 0.5,
                        color:
                            AppColors.greyColor.lightModeColor.withOpacity(0.5),
                      ),
                    ),
                  )
                : inputDecoration(context: context).copyWith(
                    contentPadding: EdgeInsets.all(10.r),
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    border: OutlineInputBorder().copyWith(
                      borderSide: BorderSide(
                          width: 0.5,
                          color: getColorByTheme(
                            context: context,
                            colorClass: AppColors.errorColor,
                          )),
                    ),
                    focusedBorder: OutlineInputBorder().copyWith(
                      borderSide: BorderSide(
                        color: getColorByTheme(
                          context: context,
                          colorClass: AppColors.errorColor,
                        ),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder().copyWith(
                      borderSide: BorderSide(
                        color: getColorByTheme(
                          context: context,
                          colorClass: AppColors.errorColor,
                        ),
                      ),
                    ),
                  ),
          ),
          dropdownBuilder: (context, item) {
            return widget.itemAsString != null && item != null
                ? TextWidget(
                    widget.itemAsString!(item).toString(),
                  )
                : TextWidget(
                    widget.hintText ?? "Select",
                    color: AppColors.darkGreyColor,
                    // .copyWith(color: Theme.of(context).dividerColor),
                  );
          },
          onChanged: widget.onChanged,
          items: widget.items,
          itemAsString: widget.itemAsString,
          validator: widget.validatorFunc,
          enabled: widget.enabled,
        ),
      ],
    );
  }
}
