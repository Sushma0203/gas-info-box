import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourist_list_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/mixin/tourist_list_mixin.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/tourist_list_item_widget.dart';

class TouristPlacesListWidget extends StatefulWidget {
  final int categoryId;
  final String categoryName;
  const TouristPlacesListWidget(
      {super.key, required this.categoryId, required this.categoryName});

  @override
  State<TouristPlacesListWidget> createState() =>
      _TouristPlacesListWidgetState();
}

class _TouristPlacesListWidgetState extends State<TouristPlacesListWidget>
    with TouristListMixin {
  @override
  void initState() {
    fetchTouristList(
      placeId: widget.categoryId,
      isRefresh: true,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: widget.categoryName,
      ),
      body: BlocBuilder<TouristListCubit, AbsPaginationState<List<TouristDao>>>(
        builder: (context, state) {
          return AbsPaginationView(
            absNormalStatus: state.absNormalStatus,
            data: state.data ?? [],
            onTapToRefresh: () {
              fetchTouristList(
                placeId: widget.categoryId,
                isRefresh: true,
              );
            },
            onLoadMore: () {},
            child: ListViewWidget(
              items: state.data ?? [],
              itemBuilder: (item, int index) {
                return TouristListItemWidget(
                  dao: item,
                );
              },
            ).padHorizontal(),
          );
        },
      ),
    );
  }
}
