import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';

class GenericTabBarWidget<T> extends StatefulWidget {
  final List<T> tabItems;
  final int selectedTabIndex;
  final String Function(T item) titleBuilder;
  final int? Function(T item)? countBuilder;
  final ColorModel? borderColor;
  final ColorModel? selectedBorderColor;
  final ColorModel? backgroundColor;
  final ColorModel? dividerColor;
  final ColorModel? fontColor;
  final ColorModel? selectedFontColor;
  final TabType tabType;
  final VoidCallbackWithValue<T>? onTap;
  final bool showCount;

  const GenericTabBarWidget({
    super.key,
    required this.tabItems,
    required this.titleBuilder,
    this.countBuilder,
    this.selectedTabIndex = 0,
    this.borderColor,
    this.selectedBorderColor,
    this.backgroundColor,
    this.dividerColor,
    this.fontColor,
    this.selectedFontColor,
    this.tabType = TabType.normal,
    this.onTap,
    this.showCount = false,
  });

  @override
  State<GenericTabBarWidget<T>> createState() => _GenericTabBarWidgetState<T>();
}

class _GenericTabBarWidgetState<T> extends State<GenericTabBarWidget<T>> {
  final ValueNotifier<int> _selectedIndex = ValueNotifier<int>(0);

  @override
  void initState() {
    _selectedIndex.value = widget.selectedTabIndex;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant GenericTabBarWidget<T> oldWidget) {
    if (oldWidget.selectedTabIndex != widget.selectedTabIndex) {
      _selectedIndex.value = widget.selectedTabIndex;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35.h,
      child: ListView.separated(
        separatorBuilder: (BuildContext ctx, int index) =>
            widget.tabType == TabType.normal
                ? 0.horizontalSpace
                : 10.horizontalSpace,
        itemBuilder: (BuildContext ctx, int index) {
          T tabItem = widget.tabItems[index];
          final title = widget.titleBuilder(tabItem);
          final count = widget.countBuilder?.call(tabItem);

          return ValueListenableBuilder<int>(
            valueListenable: _selectedIndex,
            builder: (BuildContext ctx, int selectedIndex, __) {
              final bool isSelected = selectedIndex == index;
              return Container(
                margin: EdgeInsets.zero,
                decoration: widget.tabType == TabType.normal
                    ? null
                    : BoxDecoration(
                        color: isSelected && widget.backgroundColor != null
                            ? getColorByTheme(
                                context: context,
                                colorClass: widget.backgroundColor!,
                              )
                            : null,
                        border: widget.borderColor != null &&
                                widget.selectedBorderColor != null
                            ? Border.all(
                                color: isSelected
                                    ? getColorByTheme(
                                        context: context,
                                        colorClass: widget.selectedBorderColor!)
                                    : getColorByTheme(
                                        context: context,
                                        colorClass: widget.borderColor!),
                                width: 1.w,
                              )
                            : null,
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            kDefaultBorderRadius - 4.r,
                          ),
                        ),
                      ),
                child: IntrinsicWidth(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          TextWidget(
                            title,
                            color:
                                isSelected && widget.selectedFontColor != null
                                    ? widget.selectedFontColor!
                                    : widget.fontColor,
                            textOptions: TextOptions(
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                            textType: TextTypeConstants.custom,
                          ).padHorizontal(
                            horizontal:
                                widget.tabType == TabType.normal ? 8.w : 5.w,
                          ),
                          if (widget.showCount && count != null)
                            TextWidget(
                              '(${count})',
                              color:
                                  isSelected && widget.selectedFontColor != null
                                      ? widget.selectedFontColor!
                                      : widget.fontColor,
                            ),
                        ],
                      ),
                      if (widget.tabType == TabType.normal) ...<Widget>{
                        2.verticalSpace,
                        Container(
                          height: 3,
                          decoration: BoxDecoration(
                            color: isSelected && widget.dividerColor != null
                                ? getColorByTheme(
                                    context: context,
                                    colorClass: widget.dividerColor!)
                                : Colors.transparent,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(kDefaultBorderRadius),
                              topRight: Radius.circular(kDefaultBorderRadius),
                            ),
                          ),
                        ),
                      },
                    ],
                  ).padHorizontal(horizontal: 5.w),
                ),
              ).onTap(
                () {
                  _selectedIndex.value = index;
                  if (widget.onTap != null) {
                    widget.onTap!(tabItem);
                  }
                },
              );
            },
          );
        },
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        primary: false,
        itemCount: widget.tabItems.length,
      ),
    );
  }
}
