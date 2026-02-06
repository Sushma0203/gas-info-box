import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/doit_wada_model.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_ward_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/screen/ward_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/widget/wada_item_widget.dart';

class DoitWardsScreen extends StatefulWidget {
  const DoitWardsScreen({super.key});

  @override
  State<DoitWardsScreen> createState() => _DoitWardsScreenState();
}

class _DoitWardsScreenState extends State<DoitWardsScreen> {
  @override
  void initState() {
    initFetch();

    super.initState();
  }

  initFetch() {
    BlocProvider.of<DoitWardCubit>(context).fetchWardList(
      isToRefresh: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FEFF),
      appBar: AppbarWidget(
        backgroundColor: AppColors.whiteColor.lightModeColor,
        showBackButton: true,
        title: 'वार्ड',
      ),
      body: ScreenPadding(
        child: BlocBuilder<DoitWardCubit, AbsNormalState<List<WardDao>>>(
          builder: (context, state) {
            List<WardDao> wardList = List.from(state.data ?? []);
            wardList.sort(
              (a, b) => (a.wardNo ?? 0).compareTo(b.wardNo ?? 0),
            );
            return AbsNormalView(
              absNormalStatus: state.absNormalStatus,
              onTapToRefresh: () {
                initFetch();
              },
              child: ListViewWidget(
                items: wardList,
                itemCount: state.data?.length ?? 0,
                itemBuilder: (context, index) {
                  WardDao wardModel = wardList[index];

                  return WardItemWidget(
                    dao: wardModel,
                  ).onTap(
                    () {
                      getIt<NavigationService>().pushNamed(
                        RouteName.wardDetailScreen,
                        arguments: WardDetailScreenArg(
                          wardNo: wardModel.wardNo ?? 0,
                          id: wardModel.wardNo ?? 0,
                          name: wardModel.wardNo.toString(),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
