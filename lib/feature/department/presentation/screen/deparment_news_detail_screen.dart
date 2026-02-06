import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_artice_detail_cubit.dart';

class DeparmentNewsDetailScreen extends StatefulWidget {
  final int articleId;
  const DeparmentNewsDetailScreen({super.key, required this.articleId});

  @override
  State<DeparmentNewsDetailScreen> createState() =>
      _DeparmentNewsDetailScreenState();
}

class _DeparmentNewsDetailScreenState extends State<DeparmentNewsDetailScreen> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<HomeArticeDetailCubit>().fetchArticle(id: widget.articleId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(),
      body: BlocBuilder<HomeArticeDetailCubit, AbsNormalState<ArticleDao>>(
        builder: (context, state) {
          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {},
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: NetworkImageCacheWidget(imageUrl: ''),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
