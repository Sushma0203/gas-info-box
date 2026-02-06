import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/important_place_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/important_place_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/widget/important_places_widget.dart';

class ImportantPlacesScreen extends StatefulWidget {
  const ImportantPlacesScreen({super.key});

  @override
  _ImportantPlacesScreenState createState() => _ImportantPlacesScreenState();
}

class _ImportantPlacesScreenState extends State<ImportantPlacesScreen> {
  @override
  void initState() {
    loadData(isRefresh: true);
    super.initState();
  }

  loadData({bool isRefresh = false}) {
    BlocProvider.of<ImportantPlaceCubit>(context)
        .fetchDoItImportantPlaceber(isToRefresh: isRefresh);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        showBackButton: true,
        title: l10.important_places,
      ),
      body: BlocBuilder<ImportantPlaceCubit,
          AbsNormalState<List<DoItImportantPlace>>>(
        builder: (context, state) {
          return AbsNormalView(
              absNormalStatus: state.absNormalStatus,
              onTapToRefresh: () {
                loadData(isRefresh: true);
              },
              child: ListView.separated(
                  separatorBuilder: (context, index) => 10.verticalSpace,
                  itemCount: state.data?.length ?? 0,
                  itemBuilder: (context, index) {
                    return ImportantPlacesWidget(
                      index: index + 1,
                      place: state.data?[index] ?? DoItImportantPlace(),
                    );
                  }));
        },
      ),
    );
  }
}
