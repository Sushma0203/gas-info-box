import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_list_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/program_level_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_list_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/sugestion_progress_status_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/suggestion_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/suggestion_item_widget.dart';

class SuggestionListWidget extends StatefulWidget {
  const SuggestionListWidget({super.key});

  @override
  State<SuggestionListWidget> createState() => _SuggestionListWidgetState();
}

class _SuggestionListWidgetState extends State<SuggestionListWidget> {
  @override
  void initState() {
    getIt<SuggestionListCubit>().fetchSuggestionList(
      isToRefresh: true,
    );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SuggestionListCubit,
        AbsPaginationState<List<SuggestionlistDao>>>(
      builder: (context, state) {
        return AbsPaginationView(
          onLoadMore: () {
            getIt<SuggestionListCubit>().fetchSuggestionList();
          },
          absNormalStatus: state.absNormalStatus,
          data: state.data ?? [],
          onTapToRefresh: () {
            getIt<SuggestionListCubit>().fetchSuggestionList(
              isToRefresh: true,
            );
          },
          child: ListViewWidget(
            items: state.data ?? [],
            itemCount: state.data?.length ?? 0,
            itemBuilder: (_, index) {
              final SuggestionlistDao item = state.data![index];
              return SuggestionItemWidget(
                dao: item,
              ).onTap(() {
                getIt<NavigationService>().pushNamed(
                  RouteName.suggestionDetailScreen,
                  arguments: SuggestionDetailScreenArg(
                    id: item.id,
                    suggestionTopicName: item.suggestionTopic?.nameNe,
                  ),
                );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => SuggestionDetailScreen(
                //       suggestion: item,
                //     ),
                //   ),
                // );
              });
            },
          ),
        );
      },
    );
  }
}
