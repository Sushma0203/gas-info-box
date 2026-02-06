import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GridViewWidget<T> extends StatelessWidget {
  final List<T> items;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final Widget Function(T item, int index) itemBuilder;
  final Widget? separatorWidget;
  final int? itemCount;
  final EdgeInsetsGeometry? padding;
  final bool reverse;
  final Axis scrollDirection;
  final double? childAspectRatio;
  final int crossAxisCount;

  const GridViewWidget({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.shrinkWrap = true,
    this.physics,
    this.separatorWidget,
    this.itemCount,
    this.padding,
    this.reverse = false,
    this.scrollDirection = Axis.vertical,
    this.childAspectRatio,
    this.crossAxisCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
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
      itemCount: itemCount ?? items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio ?? 0.96,
        crossAxisSpacing: 8.w,
        mainAxisSpacing: 8.h,
      ),
    );
  }
}
