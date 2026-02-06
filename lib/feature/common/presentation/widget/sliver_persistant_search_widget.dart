import 'package:flutter/material.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';

class PersistentSearchHeader extends SliverPersistentHeaderDelegate {
  final Widget child;

  PersistentSearchHeader({required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: getColorByTheme(
        context: context,
        colorClass: AppColors.whiteColor,
      ), // Background color for the persistent header
      padding: EdgeInsets.symmetric(
        horizontal: kDefault10HorizontalSpace,
      ),
      child: child,
    );
  }

  @override
  double get maxExtent => 30.0; // Height of the search bar
  @override
  double get minExtent => 30.0;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
