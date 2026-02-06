import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';

enum TabBarLayout { listView, wrap, grid }

class TabBarWidget extends StatefulWidget {
  final List<TabBarModel> tabItems;
  final int selectedTabIndex;
  final ColorModel? borderColor;
  final ColorModel? selectedBorderColor;
  final ColorModel? backgroundColor;
  final ColorModel? dividerColor;
  final ColorModel? fontColor;
  final ColorModel? selectedFontColor;
  final TabType tabType;
  final VoidCallbackWithValue<TabBarModel>? onTap;
  final bool showCount;
  final TabBarLayout layout;
  final double? itemWidth;
  final double? tabHeight;

  const TabBarWidget({
    super.key,
    required this.tabItems,
    this.selectedTabIndex = 0,
    this.tabHeight,
    this.borderColor,
    this.selectedBorderColor,
    this.backgroundColor,
    this.dividerColor,
    this.fontColor,
    this.selectedFontColor,
    this.tabType = TabType.normal,
    this.onTap,
    this.showCount = false,
    this.layout = TabBarLayout.listView,
    this.itemWidth,
  });

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();
}

class _TabBarWidgetState extends State<TabBarWidget> {
  final ValueNotifier<int> _selectedIndex = ValueNotifier<int>(0);

  @override
  void initState() {
    _selectedIndex.value = widget.selectedTabIndex;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant TabBarWidget oldWidget) {
    if (oldWidget.selectedTabIndex != widget.selectedTabIndex) {
      _selectedIndex.value = widget.selectedTabIndex;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:
          widget.layout == TabBarLayout.wrap ? null : widget.tabHeight ?? 35.h,
      child: widget.layout == TabBarLayout.grid
          ? GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 4),
              itemBuilder: (context, index) {
                return _buildTabItem(context, index)
                    .padBottom(bottom: 10.h)
                    .padRight(
                      right: 10.w,
                    );
              },
              itemCount: widget.tabItems.length,
            )
          : widget.layout == TabBarLayout.listView
              ? ListView.separated(
                  separatorBuilder: (BuildContext ctx, int index) =>
                      widget.tabType == TabType.normal
                          ? 0.horizontalSpace
                          : 10.horizontalSpace,
                  itemBuilder: _buildTabItem,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  scrollDirection: Axis.horizontal,
                  primary: false,
                  itemCount: widget.tabItems.length,
                )
              : Wrap(
                  runSpacing: 10.h,
                  spacing: widget.tabType == TabType.normal ? 0 : 10.w,
                  children: List.generate(
                    widget.tabItems.length,
                    (int index) => _buildTabItem(context, index),
                  ),
                ),
    );
  }

  Widget _buildTabItem(BuildContext ctx, int index) {
    TabBarModel tabItemModel = widget.tabItems[index];
    return ValueListenableBuilder<int>(
      valueListenable: _selectedIndex,
      builder: (BuildContext ctx, int selectedIndex, __) {
        final bool isSelected = selectedIndex == index;
        return Container(
          width: widget.itemWidth,
          padding: widget.layout == TabBarLayout.wrap
              ? EdgeInsets.all(6.r)
              : EdgeInsets.all(4.r),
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
                      14.r,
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
                      tabItemModel.title,
                      color: isSelected && widget.selectedFontColor != null
                          ? widget.selectedFontColor!
                          : widget.fontColor,
                      textOptions: TextOptions(
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                      textType: TextTypeConstants.custom,
                      textAlign: TextAlign.center,
                    ).padHorizontal(
                      horizontal: widget.tabType == TabType.normal ? 8.w : 5.w,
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
              widget.onTap!(tabItemModel);
            }
          },
        );
      },
    );
  }
}
