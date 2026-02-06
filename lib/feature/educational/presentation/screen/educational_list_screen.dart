import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/educational/domain/educational_model.dart';
import 'package:gas_flutter/feature/educational/presentation/cubit/educational_list_cubit.dart';
import 'package:gas_flutter/feature/educational/presentation/widget/educational_list_item_widget.dart';

class EducationalListScreen extends StatefulWidget {
  const EducationalListScreen({super.key});

  @override
  State<EducationalListScreen> createState() => _EducationalListScreenState();
}

class _EducationalListScreenState extends State<EducationalListScreen> {

  @override
  void initState() {
      initFetch();
    _fetchList(isRefresh: true);
    super.initState();
  }

  /// Fetch API
  void _fetchList({bool isRefresh = true}) {
    context.read<EducationalListCubit>().fetchEducationalList(
          isToRefresh: isRefresh,
        );
  }
    initFetch() {
    BlocProvider.of<EducationalListCubit>(context).fetchEducationalList(
      isToRefresh: true,
    );
  }

  /// Pull to refresh
  // Future<void> _onRefresh() async {
  //  context.read<EducationalListCubit>().fetchEducationalList(
  //         isToRefresh: true,
  //       );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: "शैक्षिक संस्था"),

      body: BlocBuilder<EducationalListCubit,
          AbsPaginationState<List<EducationalModel>>>(
        builder: (context, state) {
          final list = state.data ?? [];

          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            isToEnablePullToRefresh: true,
            // onTapToRefresh: () => initState(),
            onTapToRefresh: () {
                            initFetch();
                          },
            // child: RefreshIndicator(
            //   onRefresh: _onRefresh,

              child: list.isEmpty
                  ? ListView(
                      children: const [
                        SizedBox(height: 300),
                        Center(child: Text("No data found")),
                      ],
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 20),
                      itemCount: list.length,
                      itemBuilder: (_, index) {
                        return EducationalListItemWidget(model: list[index]);
                      },
                    ),
            // ),
          );
        },
      ),
    );
  }
}
