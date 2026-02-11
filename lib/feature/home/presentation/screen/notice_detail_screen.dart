import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/info_message/info_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/notice_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_notice_detail_cubit.dart';
import 'package:gas_flutter/feature/yojana/domain/yojana_detail_model.dart';
import 'package:gas_flutter/feature/yojana/presentation/cubit/yojana_detail_cubit.dart';
import 'package:gas_flutter/feature/yojana/presentation/screen/file_view_screen.dart';
import 'package:gas_flutter/feature/yojana/presentation/screen/photo_view_screen.dart';

class NoticeDetailScreenArg {
  final String? id;
  const NoticeDetailScreenArg(this.id);
}

class NoticeDetailScreen extends StatefulWidget {
  final NoticeDetailScreenArg arg;
  // final YojanaModel arg;
  const NoticeDetailScreen({super.key, required this.arg});

  @override
  State<NoticeDetailScreen> createState() => _NoticeDetailScreenState();
}

class _NoticeDetailScreenState extends State<NoticeDetailScreen> {
  @override
  void initState() {
    fetchDetails();
    super.initState();
  }

  void fetchDetails() {
    context.read<HomeNoticeDetailCubit>().fetchNotice(
          id: widget.arg.id.toString(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppbarWidget(title: isEnglish ? 'Notice Information' : "सूचना विवरण"),
      body: BlocBuilder<HomeNoticeDetailCubit, AbsNormalState<NoticeDao>>(
        builder: (context, state) {
          // final NoticeDao noticeInfo = state.data ?? NoticeDao();
          // print(state.data);
          // print(noticeInfo.id);
          final NoticeDao? noticeInfo = state.data;

          return AbsNormalView(
            onTapToRefresh: fetchDetails,
            absNormalStatus: state.absNormalStatus,
            child: _Body(data: noticeInfo),
          );
        },
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final NoticeDao? data;
  const _Body({this.data});

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return const NoDataWidget(message: 'डाटा उपलब्ध छैन');
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerCard(),
          // TextWidget(
          //   isEnglish ? (data?.notice ?? '') : (data?.noticeNe ?? ''),
          //   textType: TextTypeConstants.custom,
          //   textOptions: TextOptions(
          //     fontSize: 20.sp,
          //     fontWeight: FontWeight.w600,
          //   ),
          // ),
          20.verticalSpace,
          _imageShow(
            context: context,
            imagePath: data?.imagePath ?? '',
            index: 0,
          ),

          // ImageRendererWidget(
          //   url: data?.imagePath,
          //   height: 65.h,
          //   width: 60.w,
          //   fit: BoxFit.cover,
          // ),
          if ((data!.description ?? '').isNotEmpty) ...[
            20.verticalSpace,
            _descriptionsCard(),
          ],
        ],
      ),
    );
  }

  /// ================= HEADER =================
  Widget _headerCard() {
    return InfoViewWidget(
      maxLines: 6,
      msg: isEnglish ? data!.notice ?? '-' : data!.noticeNe ?? '-',
    );

    // return CardContainerWidget(
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       TextWidget(
    //         isEnglish ? data!.notice ?? '-' : data!.noticeNe ?? '-',
    //       ),
    //       10.verticalSpace,
    //       Wrap(
    //         spacing: 8,
    //         children: [
    //           _chip('वार्ड ${data!.wardNo ?? '-'}'),
    //         ],
    //       ),
    //     ],
    //   ),
    // );
  }

  /// ================= REMARKS =================
  Widget _descriptionsCard() {
    return Column(
      children: [
        _sectionTitle('विवरण'),
        CardContainerWidget(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HtmlWidget(
                data!.description ?? '<p>विवरण उपलब्ध छैन</p>',
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// ================= COMMON =================
  Widget _sectionTitle(String title, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.green),
            8.horizontalSpace,
          ],
          TextWidget(
            title ?? '',
            color: AppColors.primaryColor,
            textType: TextTypeConstants.custom,
            textOptions: TextOptions(
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _imageShow({
    required BuildContext context,
    required String imagePath,
    required int index,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FileViewerScreen(file: imagePath),
          ),
        );
      },
      child: Center(
        child: ImageRendererWidget(
          url: imagePath,
          width: double.infinity,
          fit: BoxFit.cover,
          height: 250.h,
        ),
      ),
    );
  }
}

extension on HtmlWidget {
  get isEmpty => null;
}

class NoDataWidget extends StatelessWidget {
  final String message;
  const NoDataWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.info_outline, size: 32, color: Colors.grey),
        8.verticalSpace,
        TextWidget(message),
      ],
    );
  }
}
