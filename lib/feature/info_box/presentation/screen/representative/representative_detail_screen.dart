import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_detail_cubit.dart';

class RepresentativeDetailScreen extends StatefulWidget {
  final int id;
  const RepresentativeDetailScreen({super.key, required this.id});

  @override
  State<RepresentativeDetailScreen> createState() =>
      RepresentativeDetailScreenState();
}

class RepresentativeDetailScreenState
    extends State<RepresentativeDetailScreen> {
  @override
  void initState() {
    fetchRepresentativeDetail(id: widget.id);
    // TODO: implement initState

    super.initState();
  }

  void fetchRepresentativeDetail({required int id}) {
    context.read<RepresentativeDetailCubit>().fetchDetails(
          id: id,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(),
      body: BlocBuilder<RepresentativeDetailCubit,
          AbsNormalState<RepresentiveDao>>(
        builder: (context, state) {
          final RepresentiveDao? dao = state.data;

          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {
              fetchRepresentativeDetail(
                id: widget.id,
              );
            },
            child: Column(
              children: [
                20.verticalSpace,
                // NetworkImageCacheWidget(
                //   imageUrl: state.data?.photoUploadPath ?? '',
                //   height: 150.h,
                // ),
                // TextWidget(
                //   isEnglish
                //       ? dao?.electedDesignation?.nameEn ?? ''
                //       : dao?.electedDesignation?.nameNe ?? '',
                // ),
                // CardContainerWidget(
                //   child: Column(
                //     children: [
                //       KeyValuePairWidget(
                //         label: 'email',
                //         value: dao?.email ?? '',
                //       )
                //     ],
                //   ),
                // )
              ],
            ),
          );
        },
      ),
    );
  }
}
