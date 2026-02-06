import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/extended_container_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/law_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/rules_and_regulation_cubit.dart';

class RuleAndRegulationScreen extends StatefulWidget {
  const RuleAndRegulationScreen({super.key});

  @override
  _RuleAndRegulationScreenState createState() =>
      _RuleAndRegulationScreenState();
}

class _RuleAndRegulationScreenState extends State<RuleAndRegulationScreen> {
  @override
  void initState() {
    initFunc();
    super.initState();
  }

  initFunc() {
    BlocProvider.of<RulesAndRegulationCubit>(context).fetchRules();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        showBackButton: true,
        title: l10.rules_and_regulation,
      ),
      body: BlocBuilder<RulesAndRegulationCubit, AbsNormalState<List<DoItLaw>>>(
        builder: (context, state) {
          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {
              initFunc();
            },
            child: ScreenPadding(
              child: ListView.separated(
                shrinkWrap: true,
                separatorBuilder: (context, index) => SizedBox(
                  height: 10.h,
                ),
                padding: EdgeInsets.only(bottom: 20.h),

                // physics: NeverScrollableScrollPhysics(),
                itemCount: state.data?.length ?? 0,
                itemBuilder: (context, index) {
                  return ExtendableContainer(
                    law: state.data?[index] ??
                        DoItLaw(
                          title: "",
                          document: "",
                        ),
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
