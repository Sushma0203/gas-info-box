import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/icon_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_serice_news_tabbar_widget.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';

class DeparmentDetailScreen extends StatefulWidget {
  final DeparmentModel arg;

  const DeparmentDetailScreen({super.key, required this.arg});

  @override
  State<DeparmentDetailScreen> createState() => DeparmentDetailScreenState();
}

class DeparmentDetailScreenState extends State<DeparmentDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: isEnglish ? widget.arg.nameEn : widget.arg.nameNp,
        titleFontColor: AppColors.primaryColor,
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight:
                  (widget.arg.deparmentInfo?.slogan.toString().length ?? 0) >
                          120
                      ? 200.h
                      : 170.h,
              actions: [
                SizedBox(),
              ],
              automaticallyImplyLeading: false,
              flexibleSpace: FlexibleSpaceBar(
                background: BranchSummaryWidget(
                  designation: isEnglish
                      ? (widget.arg.deparmentInfo?.branchHead?.designation
                              ?.name ??
                          '')
                      : (widget.arg.deparmentInfo?.branchHead?.designation
                              ?.nameNe ??
                          ''),
                  logoUrl: widget.arg.deparmentInfo?.logoPath ?? '--',
                  slogan: widget.arg.deparmentInfo?.slogan ?? ' --',
                  headName: isEnglish
                      ? widget.arg.deparmentInfo?.branchHead?.fullname ?? 'N/A'
                      : widget.arg.deparmentInfo?.branchHead?.fullnameNe ??
                          'N/A',
                  contactNo: widget.arg.deparmentInfo?.contactNo ?? 'N/A',
                  fax: widget.arg.deparmentInfo?.fax ?? '',
                  headPhone:
                      widget.arg.deparmentInfo?.branchHead?.phoneNumber ?? '',
                ),
              ),
            ),
            SliverAppBar(
              pinned: true,
              titleSpacing: 0,
              automaticallyImplyLeading: false,
              actions: const <Widget>[SizedBox()],
              title: const DeparmentSericeNewsTabbarWidget().padVertical(),
            ),
          ];
        },
        body: DepartmentDetailTabviewWidget(
          deparmentWiseNews: DeparmentWardWiseNews(
            id: widget.arg.id ?? 0,
            type: 'news',
          ),
          arg: widget.arg,
        ),
      ),
    );
  }
}

class BranchSummaryWidget extends StatelessWidget {
  final String logoUrl;
  final String slogan;
  final String contactNo;
  final String fax;
  final String headName;
  final String headPhone;
  final String designation;

  const BranchSummaryWidget(
      {super.key,
      required this.logoUrl,
      required this.slogan,
      required this.contactNo,
      required this.fax,
      required this.headName,
      required this.headPhone,
      required this.designation});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(25, 0, 0, 0),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: EdgeInsets.all(
        6.r,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔷 Logo + Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18.r),
                  color: AppColors.primaryColor.lightModeColor.withAlpha(40),
                ),
                padding: EdgeInsets.all(10.r),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 24.r,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: NetworkImage(logoUrl),
                      onBackgroundImageError: (_, __) =>
                          const Icon(Icons.account_balance, size: 28),
                    ),
                    8.verticalSpace,
                    TextWidget(
                      headName,
                      textType: TextTypeConstants.custom,
                      textOptions: TextOptions(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      color: AppColors.primaryColor,
                    ),
                    if (designation.isNotEmpty) ...{
                      4.horizontalSpace,
                      TextWidget(
                        designation,
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(fontSize: 11.sp),
                      ),
                    },
                    4.verticalSpace,
                    TextWidget(
                      headPhone,
                      textType: TextTypeConstants.custom,
                      textOptions: TextOptions(fontSize: 9.sp),
                    ),
                  ],
                ),
              ),
              10.horizontalSpace,
              Expanded(
                child: Text(
                  slogan.replaceAll("``", "“").replaceAll("''", "”"),
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    // fontStyle: FontStyle.italic,
                    height: 1.6,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Color(0xFF333333),
        ),
      ),
    );
  }

  Widget _infoTile(
      {required IconData icon, required String label, required String value}) {
    return TextWidget(
      value,
    );
  }
}
