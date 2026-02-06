import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/yojana/domain/yojana_model.dart';
import 'package:gas_flutter/feature/yojana/presentation/cubit/yojana_list_cubit.dart';
import 'package:gas_flutter/feature/yojana/presentation/widget/yojana_list_item_widget.dart';

class YojanaListScreen extends StatefulWidget {
  const YojanaListScreen({super.key});

  @override
  State<YojanaListScreen> createState() => _YojanaListScreenState();
}

class _YojanaListScreenState extends State<YojanaListScreen> {

  @override
  void initState() {
      initFetch();
    _fetchList(isRefresh: true);
    super.initState();
  }

  /// Fetch API
  void _fetchList({bool isRefresh = true}) {
    context.read<YojanaListCubit>().fetchYojanaList(
          isToRefresh: isRefresh,
        );
  }
    initFetch() {
    BlocProvider.of<YojanaListCubit>(context).fetchYojanaList(
      isToRefresh: true,
    );
  }

  /// Pull to refresh
  // Future<void> _onRefresh() async {
  //  context.read<YojanaListCubit>().fetchYojanaList(
  //         isToRefresh: true,
  //       );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: "योजना प्रगति"),

      body: BlocBuilder<YojanaListCubit,
          AbsPaginationState<List<YojanaModel>>>(
        builder: (context, state) {
          final list = state.data ?? [];
          print(getLoggedInUserRole);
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
                      physics: const BouncingScrollPhysics(),
                      itemCount: list.length,
                      itemBuilder: (_, index) {
                        return YojanaListItemWidget(dao: list[index]);
                      },
                      
                    ),
            // ),
          );
        },
      ),
    );
  }
}
