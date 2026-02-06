import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_list_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/sugestion_progress_status_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/suggestion_respond_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class SuggestionDetailScreenArg {
  final int? id;
  final String? suggestionTopicName;

  SuggestionDetailScreenArg({this.id, this.suggestionTopicName});
}

class SuggestionDetailScreen extends StatefulWidget {
  final SuggestionDetailScreenArg suggestion;

  const SuggestionDetailScreen({super.key, required this.suggestion});

  @override
  State<SuggestionDetailScreen> createState() => _SuggestionDetailScreenState();
}

class _SuggestionDetailScreenState extends State<SuggestionDetailScreen> {
  @override
  void initState() {
    getIt<SuggestionProgress>().suggestionprogressList(
      suggestionid: widget.suggestion.id.toString(),
    );

    context.read<SuggestionDetailCubit>().fetchDetails(
          id: widget.suggestion.id ?? 0,
        );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'सुझाव विवरण',
      ),
      floatingActionButton: ButtonWidget(
        title: 'पुनरावलोकन गर्नुहोस्',
        width: 180.w,
        height: 50.h,
        onTap: () {
          getIt<NavigationService>()
              .pushNamed(RouteName.suggestionnRespondScreen,
                  arguments: SuggestionRespondScreenArguments(
                    isFromSuggestion: true,
                    id: widget.suggestion.id,
                  ));
        },
      ).visible(
        // Navigate to review screen
        getIt<MyProfileCubit>().state.myProfileState.data?.role ==
            AuthConstant.administrator,
      ),
      body:
          BlocBuilder<SuggestionDetailCubit, AbsNormalState<SuggestionlistDao>>(
        builder: (context, state) {
          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            data: [state.data],
            onTapToRefresh: () {
              context.read<SuggestionDetailCubit>().fetchDetails(
                    id: widget.suggestion.id ?? 0,
                  );
            },
            child: ScreenPadding(
              child: ShadowBorderContainer(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      KeyValuePairWidget(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        label: 'सुझाव विषय',
                        value: state.data?.suggestionTopic?.nameNe ??
                            'कुनै विषय उपलब्ध छैन',
                      ),
                      const SizedBox(height: 12),
                      KeyValuePairWidget(
                        label: '👤 Suggested By',
                        value: state.data?.suggestedByName ?? 'N/A',
                      ),
                      10.verticalSpace,
                      KeyValuePairWidget(
                        label: '📞 Mobile Number',
                        value: state.data?.suggestedByMobile ?? 'N/A',
                      ),
                      10.verticalSpace,
                      KeyValuePairWidget(
                        label: '📝 Remarks',
                        value: state.data?.remarks ??
                            'कुनै टिप्पणी प्रदान गरिएको छैन।',
                      ),
                      10.verticalSpace,
                      KeyValuePairWidget(
                        label: '📎 संलग्न कागजात',
                        value: '',
                      ),
                      if (state.data?.documentUpload != null &&
                          !(state.data?.documentUpload?.endsWith('storage') ??
                              false)) ...{
                        ImageRendererWidget(
                          url: state.data?.documentUpload ?? '',
                        )
                      } else ...{
                        TextWidget('कुनै कागजात संलग्न छैन।')
                      },
                      BlocBuilder<SuggestionProgress,
                          AbsPaginationState<List<SuggestionProgressDao>>>(
                        builder: (context, state) {
                          return ListViewWidget<SuggestionProgressDao>(
                              items: state.data ?? [],
                              padding: EdgeInsets.only(top: 10.h),
                              itemBuilder: (item, index) {
                                return TimelineItemWidget(
                                  status: item.suggestionStatus?.nameNe ?? '',
                                  description: item.remarks ?? '',
                                );
                              });
                        },
                      )
                    ],
                  ).padAll(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
