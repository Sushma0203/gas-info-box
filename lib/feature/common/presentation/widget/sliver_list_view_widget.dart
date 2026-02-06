import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SliverListViewWidget<T> extends StatelessWidget {
  final Widget Function(T item, int index) itemBuilder;
  final List<T> items;
  final ScrollPhysics? physics;
  final Widget? separatorWidget;
  final int? itemCount;
  final EdgeInsetsGeometry? padding;
  final bool reverse;
  final Axis scrollDirection;

  const SliverListViewWidget({
    super.key,
    required this.itemBuilder,
    required this.items,
    this.physics,
    this.separatorWidget,
    this.itemCount,
    this.padding,
    this.reverse = false,
    this.scrollDirection = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      separatorBuilder: (context, index) => separatorWidget ?? 5.verticalSpace,
      itemBuilder: (context, index) {
        return itemBuilder(items[index], index);
      },
      itemCount: items.length,
      addRepaintBoundaries: true,
      addAutomaticKeepAlives: true,
    );
  }
}
