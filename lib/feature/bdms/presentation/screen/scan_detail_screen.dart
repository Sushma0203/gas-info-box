import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_preview_screen.dart';
import 'package:gas_flutter/core/app_template/widget/no_data_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_detail_model.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_model.dart';
import 'package:gas_flutter/feature/bdms/presentation/cubit/scan_detail_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:intl/intl.dart';

class ScanDetailScreenArg {
  final String? id;
  final String? name;
  ScanDetailScreenArg({
    this.id,
    this.name,
  });
}

class ScanDetailScreen extends StatefulWidget {
  final ScanDetailScreenArg arg;
  const ScanDetailScreen({super.key, required this.arg});

  @override
  State<ScanDetailScreen> createState() => _ScanDetailScreenState();
}

class _ScanDetailScreenState extends State<ScanDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ScanDetailCubit>().fetchDetails(
          id: widget.arg.id ?? '0',
        );
  }
@override
  Widget build(BuildContext context) {
    return BlocBuilder<ScanDetailCubit,
        AbsNormalState<ScanDetailModel>>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppbarWidget(
            title: widget.arg.name ?? 'Scan Detail',
          ),
          body: AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            loadingWidget: const ListItemShimmer(),
            onTapToRefresh: () {
              context.read<ScanDetailCubit>().fetchDetails(
                    id: widget.arg.id ?? '0',
                  );
            },
            child: _buildBody(state.data),
          ),
        );
      },
    );
  }

  Widget _buildBody(ScanDetailModel? data) {
  
    final scan = data?.scanInfo;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// BASIC INFO
         
          20.verticalSpace,

          /// FILES
          TextWidget(
            'Scanned Files',
          ),

          12.verticalSpace,

          
          
        ],
      ),
    );
  }
}
