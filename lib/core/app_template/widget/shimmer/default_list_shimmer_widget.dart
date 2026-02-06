import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';

class DefaultListShimmerWidget extends StatelessWidget {
  final int? itemCount;

  const DefaultListShimmerWidget({super.key, this.itemCount});

  @override
  Widget build(BuildContext context) {
    final List<int> items = itemCount != null
        ? List<int>.generate(
            itemCount!,
            (int index) =>
                index +
                1) //added this functionality to generate number of shimmers accordingly
        : const <int>[1, 2, 3, 4, 5];

    return ListViewWidget<int>(
      items: items,
      shrinkWrap: true,
      separatorWidget: 10.verticalSpace,
      itemBuilder: (int ctx, int i) {
        return const ShimmerWidget(
          shimmerType: ShimmerType.basicListItem,
        );
      },
    );
  }
}

// make grid shimmer

class DefaultGridShimmerWidget extends StatelessWidget {
  final int? itemCount;
  final int crossAxisCount;

  const DefaultGridShimmerWidget({
    super.key,
    this.itemCount,
    this.crossAxisCount = 2,
  });

  @override
  Widget build(BuildContext context) {
    final List<int> items = itemCount != null
        ? List<int>.generate(
            itemCount!,
            (int index) =>
                index +
                1) //added this functionality to generate number of shimmers accordingly
        : const <int>[1, 2, 3, 4, 5];

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
        return const ShimmerWidget(
          shimmerType: ShimmerType.basicCard,
        );
      },
      itemCount: items.length,
    );
  }
}
