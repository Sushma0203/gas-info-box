import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/info_message/info_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/light_background_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/grid_view_widget.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:gas_flutter/feature/home/domain/model/nagarik_wada_patra_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/nagarik_wada_patra_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';

class NagarikWadaPatraScreen extends StatefulWidget {
  const NagarikWadaPatraScreen({super.key});

  @override
  State<NagarikWadaPatraScreen> createState() => _NagarikWadaPatraScreenState();
}

class _NagarikWadaPatraScreenState extends State<NagarikWadaPatraScreen> {
  @override
  void initState() {
    context.read<NagarikWadaPatraCubit>().fetchSlider(
          isToRefresh: true,
        );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppbarWidget(
          title: 'डिजिटल नागरिक वडापत्र',
        ),
        body: ScreenPadding(
          child: Column(
            children: [
              InfoViewWidget(
                maxLines: 6,
                msg:
                    'गोकर्णेश्वर नगरपालिकाको वडा तथा विभिन्न विभागहरूबाट प्रदान गरिने सेवाहरू, तिनीहरूमा लाग्ने दस्तुर तथा सेवा प्रदान हुने समयसम्बन्धी विवरण समेटिएको नागरिक वडापत्र (Citizen Charter)',
              ).padAll(),
              Expanded(
                child: BlocBuilder<NagarikWadaPatraCubit,
                    AbsPaginationState<List<NagarikWadaCategoryDao>>>(
                  builder: (context, state) {
                    return AbsNormalView(
                      absNormalStatus: state.absNormalStatus,
                      data: state.data,
                      onTapToRefresh: () {
                        context.read<NagarikWadaPatraCubit>().fetchSlider(
                              isToRefresh: true,
                            );
                      },
                      loadingWidget: DefaultListShimmerWidget(),
                      child: GridViewWidget<NagarikWadaCategoryDao>(
                        items: state.data ?? [],
                        childAspectRatio: 0.80,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        itemBuilder: (item, int index) {
                          return HomeServiceItemWidget(
                            dao: HomeServiceItemDao(
                              asset: item.logoPath,
                              title: isEnglish ? item.nameEn : item.nameNp,
                            ),
                            onTap: () {
                              getIt<NavigationService>().pushNamed(
                                RouteName.wadaPatraDetailScreen,
                                arguments: DepartmentServicesScreenArg(
                                  isForWadaPatra: true,
                                  id: item.id,
                                  name: isEnglish ? item.nameEn : item.nameNp,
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
            ],
          ),
        ));
  }
}
