import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/widget/gunaso_list_item_widget.dart';

class GunasoListScreen extends StatefulWidget {
  const GunasoListScreen({super.key});

  @override
  State<GunasoListScreen> createState() => _GunasoListScreenState();
}

class _GunasoListScreenState extends State<GunasoListScreen> {
  @override
  void initState() {
    fetchGunasoList(isToRefresh: true);
    // TODO: implement initState
    super.initState();
  }

  void fetchGunasoList({bool isToRefresh = false}) {
    getIt<GunasoListCubit>().fetchGunasoList(
      isToRefresh: isToRefresh,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppbarWidget(
      //   title: 'My Gunaso',
      // ),
      body: BlocBuilder<GunasoListCubit, AbsPaginationState<List<GunasoDao>>>(
        builder: (context, state) {
          return AbsPaginationView(
            absNormalStatus: state.absNormalStatus,
            data: state.data ?? [],
            onTapToRefresh: () {
              fetchGunasoList(isToRefresh: true);
            },
            onLoadMore: () {},
            child: ScreenPadding(
              child: ListViewWidget<GunasoDao>(
                items: state.data ?? [],
                itemBuilder: (item, index) {
                  return GunasoListItemWidget(
                    dao: item,
                  ).onTap(
                    () {
                      getIt<NavigationService>().pushNamed(
                        RouteName.gunasoDetailScreen,
                        arguments: GunasoDetailScreenArg(
                          id: item.id.toString(),
                          name: item.title,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
