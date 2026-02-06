import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/error_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/no_data_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_subtype/sifarish_subtype_state.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifarish_subtype_model.dart';
import '../bloc/sifarish_subtype/sifarish_subtype_bloc.dart';
import '../model/sifaris_type_model.dart';
import '../widget/sifarish_subtype_item_view.dart';

class SifarisSubListType extends StatefulWidget {
  final SifarisTypeModel sifarisType;

  SifarisSubListType(this.sifarisType);

  @override
  _SifarisSubListTypeState createState() => _SifarisSubListTypeState();
}

class _SifarisSubListTypeState extends State<SifarisSubListType> {
  @override
  void initState() {
    BlocProvider.of<SifarishSubtypeBloc>(context)
        .add(FetchSifarishSubtypeEvent(id: widget.sifarisType.id.toString()));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightPrimaryColor.lightModeColor,
      appBar: AppbarWidget(
        title: isEnglish
            ? widget.sifarisType.nameEn ?? "-"
            : widget.sifarisType.nameNp ?? "-",
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          BlocProvider.of<SifarishSubtypeBloc>(context)
            ..add(LoadingEvent())
            ..add(FetchSifarishSubtypeEvent(
                id: widget.sifarisType.id.toString()));
        },
        child: ScreenPadding(
          child: BlocBuilder<SifarishSubtypeBloc, SifarishSubtypeStateImp>(
              builder: (context, state) {
            return AbsPaginationView(
              absNormalStatus: state.subtypeList.absNormalStatus,
              data: state.subtypeList.data ?? [],
              onTapToRefresh: () {
                BlocProvider.of<SifarishSubtypeBloc>(context)
                  ..add(LoadingEvent())
                  ..add(FetchSifarishSubtypeEvent(
                      id: widget.sifarisType.id.toString()));
              },
              onLoadMore: () {
                BlocProvider.of<SifarishSubtypeBloc>(context).add(
                    FetchSifarishSubtypeEvent(
                        id: widget.sifarisType.id.toString()));
              },
              child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: state.subtypeList.data?.length,
                  itemBuilder: (context, index) {
                    final data = state.subtypeList.data?[index];
                    return SifarisSubTypeItemView(
                      sno: (index + 1).toString(),
                      data: data ?? SifarisSubtypeModel(),
                      typeModel: widget.sifarisType,
                    );
                  }),
            );
          }),
        ),
      ),
    );
  }
}
