import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/department/constants/deparment_constants.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_services_list_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/department_detail_tabbar_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_services_list_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_article_list_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_notice_list_widget.dart';

class DeparmentWardWiseNews {
  bool? isForWard;
  final int id;
  final String type;
  final int? categoryId;

  DeparmentWardWiseNews({
    required this.id,
    required this.type,
    this.isForWard,
    this.categoryId,
  });

  Map<String, dynamic> toJson() {
    return categoryId != null
        ? {'category_id': categoryId}
        : {
            if (isForWard ?? false) ...{
              "ward_no": id,
            } else ...{
              "department_id": id,
            },
            "type": 'news',
          };
  }
}

class DepartmentDetailTabviewWidget extends StatefulWidget {
  final DeparmentModel arg;
  final DeparmentWardWiseNews deparmentWiseNews;
  const DepartmentDetailTabviewWidget(
      {super.key, required this.arg, required this.deparmentWiseNews});

  @override
  State<DepartmentDetailTabviewWidget> createState() =>
      _DepartmentDetailTabviewWidgetState();
}

class _DepartmentDetailTabviewWidgetState
    extends State<DepartmentDetailTabviewWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DepartmentDetailTabbarCubit, String>(
      builder: (context, state) {
        return _buildWidget(state);
      },
    );
  }

  Widget _buildWidget(String slug) {
    switch (slug) {
      case DepartmentConstants.serviceslug:
        getIt<DeparmentServicesListCubit>().fetchServices(
          arg: DepartmentServicesScreenArg(
            name: widget.arg.nameEn,
            deparmentId: widget.arg.id.toString(),
            isForWard: widget.arg.isForWard ?? false,
          ),
          isToRefresh: true,
        );
        return DeparmentServicesListWidget(
          arg: DepartmentServicesScreenArg(
            name: widget.arg.nameEn,
            deparmentId: widget.arg.id.toString(),
            isForWard: widget.arg.isForWard ?? false,
          ),
        );

      case DepartmentConstants.newsSlug:
        return HomeArticleListWidget(
          deparmentWiseNews: widget.deparmentWiseNews,
        );

      case DepartmentConstants.noticeSlug:
        return HomeNoticeListWidget(
          arg: widget.deparmentWiseNews,
        );

      default:
        return SizedBox();
    }
  }
}
