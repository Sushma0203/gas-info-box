import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

class ListViewWidget<T> extends StatelessWidget {
  final List<T> items;
  final bool shrinkWrap;
  final Widget Function(T item, int index) itemBuilder;
  final ScrollPhysics? physics;
  final Widget? separatorWidget;
  final int? itemCount;
  final EdgeInsetsGeometry? padding;
  final bool reverse;
  final Axis scrollDirection;
  final ScrollController? controller;

  const ListViewWidget({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.shrinkWrap = true,
    this.physics,
    this.separatorWidget,
    this.itemCount,
    this.padding,
    this.reverse = false,
    this.controller,
    this.scrollDirection = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: controller,
      shrinkWrap: true,
      primary: false,
      reverse: reverse,
      addAutomaticKeepAlives: true,
      addRepaintBoundaries: true,
      scrollDirection: scrollDirection,
      physics: physics ?? const NeverScrollableScrollPhysics(),
      padding: padding,
      itemBuilder: (BuildContext ctx, int index) {
        return itemBuilder(items[index], index);
      },
      separatorBuilder: (BuildContext ctx, int index) =>
          separatorWidget ??
          (scrollDirection == Axis.horizontal
              ? 10.horizontalSpace
              : 10.verticalSpace) ??
          Divider(
            thickness: 0.5,
            color: getColorByTheme(
                    colorClass: AppColors.lightGreyColor, context: context)
                .withValues(alpha: 0.5),
            height: 0,
          ).padVertical(
            vertical: 4.h,
          ),
      itemCount: itemCount ?? items.length,
    );
  }
}
