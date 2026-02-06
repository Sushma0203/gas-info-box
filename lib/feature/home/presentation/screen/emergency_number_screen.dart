import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/emegency_number_model.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/emergency_number_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/widget/emergency_number_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoitEmergencyNumScreen extends StatefulWidget {
  @override
  State<DoitEmergencyNumScreen> createState() => _DoitEmergencyNumScreenState();
}

class _DoitEmergencyNumScreenState extends State<DoitEmergencyNumScreen> {
  void initFunc({bool isRefresh = false}) {
    BlocProvider.of<EmergencyNumberCubit>(context).fetchEmergencyNumber(
      isToRefresh: isRefresh,
    );
  }

  @override
  void initState() {
    initFunc(isRefresh: true);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: l10.emergencyNum,
        showBackButton: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          BlocProvider.of<EmergencyNumberCubit>(context)
              .fetchEmergencyNumber(isToRefresh: true);
        },
        child: BlocBuilder<EmergencyNumberCubit,
            AbsNormalState<List<EmergencyNum>>>(
          builder: (context, state) {
            return AbsNormalView(
              absNormalStatus: state.absNormalStatus,
              onTapToRefresh: () {},
              child: ListView.separated(
                separatorBuilder: (context, index) => 10.verticalSpace,
                itemCount: state.data?.length ?? 0,
                itemBuilder: (context, index) {
                  return DoItEmergencyListView(
                    index + 1,
                    state.data?[index] ?? EmergencyNum(),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
    // return SthaniyaAppBar(
    //   title: AppLocalizations.of(context)!.emergencyService,
    //   child: BlocBuilder<EmergencyNoBloc, EmergencyNoImp>(
    //       bloc: BlocProvider.of<EmergencyNoBloc>(context)
    //         ..add(EmergencyNoFetchEvent()),
    //       buildWhen: (previous, current) => previous != current,
    //       builder: (_, state) {
    //         var item = state.emergencyNum;
    //         if (item.isNotEmpty && state.status == EmergencyNoStatus.success) {
    //           return ListView.builder(
    //               itemCount: item.length,
    //               padding: EdgeInsets.zero,
    //               itemBuilder: (context, index) {
    //                 return DoItEmergencyListView(index, item[index]);
    //               });
    //         } else if (item.isEmpty &&
    //             state.status == EmergencyNoStatus.success) {
    //           return ErrorView(
    //               errorText:
    //                   AppLocalizations.of(context)!.no_emergency_num_found,
    //               onBtnTryAgainClick: () {},
    //               showBtn: false);
    //         } else if (state.status == EmergencyNoStatus.failure) {
    //           return ErrorView(
    //               errorText: AppLocalizations.of(context)!.somethingWrong,
    //               onBtnTryAgainClick: () {
    //                 BlocProvider.of<EmergencyNoBloc>(context)
    //                     .add(EmergencyNoFetchEvent());
    //               },
    //               showBtn: true);
    //         } else {
    //           return SizedBox(
    //             width: 200.0,
    //             height: 100.0,
    //             child: Shimmer.fromColors(
    //               baseColor: Colors.red,
    //               highlightColor: Colors.yellow,
    //               child: Text(
    //                 'Shimmer',
    //                 textAlign: TextAlign.center,
    //                 style: TextStyle(
    //                   fontSize: 40.0,
    //                   fontWeight: FontWeight.bold,
    //                 ),
    //               ),
    //             ),
    //           );
    //         }
    //       }),
    // );
  }
}
