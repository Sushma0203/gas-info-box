import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/domain/doit_news_model.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_news_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/widget/doit_news_list_widget.dart';

class DoitNewsScreen extends StatefulWidget {
  const DoitNewsScreen({super.key});

  @override
  State<DoitNewsScreen> createState() => _DoitNewsScreenState();
}

class _DoitNewsScreenState extends State<DoitNewsScreen> {
  @override
  void initState() {
    BlocProvider.of<DoitNewsCubit>(context)
        .fetchNewsModelber(isToRefresh: true);
    super.initState();
  }

  initFunc({
    bool isToRefresh = false,
  }) {
    BlocProvider.of<DoitNewsCubit>(context).fetchNewsModelber(
      isToRefresh: isToRefresh,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'समाचार',
      ),
      body: BlocBuilder<DoitNewsCubit, AbsNormalState<List<NewsModel>>>(
          builder: (context, state) {
        return AbsNormalView(
          loadingWidget: DefaultListShimmerWidget(),
          absNormalStatus: state.absNormalStatus,
          onTapToRefresh: () {
            BlocProvider.of<DoitNewsCubit>(context)
                .fetchNewsModelber(isToRefresh: true);
          },
          child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(
              height: 10.h,
            ),
            itemCount: state.data?.length ?? 0,
            itemBuilder: (context, index) {
              return NewsListView(
                newsModel: state.data?[index] ?? NewsModel(),
              );
            },
          ),
        );
      }),
    );
  }
}
