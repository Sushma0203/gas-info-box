import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/carousel_slider_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/description_see_more_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/screen/deparment_detail_screen.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_serice_news_tabbar_widget.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_detail_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_ward_detail_cubit.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/video_player_widget.dart';

class WardDetailScreenArg {
  int id;
  String? name;
  int? wardNo;
  WardDetailScreenArg({
    required this.id,
    this.name,
    this.wardNo,
  });
}

class WardDetailScreen extends StatefulWidget {
  final WardDetailScreenArg arg;
  const WardDetailScreen({super.key, required this.arg});

  @override
  State<WardDetailScreen> createState() => _WardDetailScreenState();
}

class _WardDetailScreenState extends State<WardDetailScreen> {
  @override
  void initState() {
    context.read<DoitWardDetailCubit>().fetchDetails(id: widget.arg.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'Ward No. ${widget.arg.name}',
      ),
      body:
          BlocBuilder<DoitWardDetailCubit, AbsNormalState<List<WardDetailDao>>>(
        builder: (context, state) {
          final dao = state.data?.firstOrNull ?? WardDetailDao();
          final headName =
              isEnglish ? dao.wardHead?.name ?? '' : dao.wardHead?.nameNe ?? '';
          final designation = isEnglish
              ? dao.wardHead?.designation?.name ?? ''
              : dao.wardHead?.designation?.nameNe ?? '';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BranchSummaryWidget(
                    contactNo: dao.wardHead?.mobile ?? "",
                    designation: designation,
                    fax: dao.fax ?? "",
                    headName: headName,
                    headPhone: dao.phoneNo ?? "",
                    logoUrl: dao.wardHead?.photoUploadPath ?? '',
                    slogan: dao.slogan ?? "",
                  ),
                  if ((dao.description ?? "").isNotEmpty) ...[
                    TextWidget(dao.description ?? "")
                        .padHorizontal(horizontal: 20),
                  ],
                  if ((dao.imageList ?? []).isNotEmpty) ...[
                    CarouselSliderWidget(
                      isToCenter: true,
                      height: 140.h,
                      viewPortionFraction: 0.9,
                      sliderImageList: (dao.imageList ?? [])
                          .map((ele) => CarouselSliderDao(imageUrl: ele))
                          .toList(),
                    ).padAll(),
                  ],
                  if ((dao.videoList ?? []).isNotEmpty) ...[
                    VideoCarouselPlayer(
                      videoUrls: [...?dao.videoList],
                    ).padAll(),
                  ],
                  if (dao.description != null &&
                      dao.description!.isNotEmpty) ...{
                    SizedBox(height: 12.h),
                    DescriptionSeeMoreWidget(
                            descrip: dao.description ??
                                'गोकर्णेश्वर नगरपालिका काठमाडौं उपत्यकाको उत्तर–पूर्वी क्षेत्रमा अवस्थित छ। यो वडा शान्त आवासीय क्षेत्र, धार्मिक महत्त्व र प्राकृतिक सौन्दर्यका लागि परिचित छ। गोकर्णेश्वर महादेव मन्दिरजस्ता ऐतिहासिक स्थलहरू र हरियालीले भरिएको गोकर्ण वन क्षेत्र समेत यस वडामा पर्दछ। यो वडामा विविध समुदायको बसोबास छ र यहाँ शैक्षिक संस्था, स्थानीय बजार तथा अन्य आवश्यक सेवा सुविधा उपलब्ध छन्।',
                            stringLength: 130)
                        .padAll(),
                  },
                ],
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: DeparmentSericeNewsTabbarWidget().padVertical(),
              ),

              Expanded(
                child: DepartmentDetailTabviewWidget(
                  deparmentWiseNews: DeparmentWardWiseNews(
                    id: widget.arg.wardNo ?? 0,
                    type: 'news',
                    isForWard: true,
                  ),
                  arg: DeparmentModel(
                    isForWard: true,
                    wardNo: widget.arg.wardNo,
                    id: widget.arg.wardNo,
                    nameEn: widget.arg.name,
                    nameNp: widget.arg.name,
                  ),
                  // arg: widget.arg,
                ),
              ),
              // SizedBox(height: 30.h),

              // TextWidget(
              //   dao.slogan ?? '',
              // ).visible(dao.slogan != null),

              // // Contact Info
              // _sectionTitle('Contact Info'),
              // if (dao.wardHead?.mobile != null)
              //   _infoRow(Icons.phone, dao.wardHead!.mobile!),
              // if (dao.email != null) _infoRow(Icons.email, dao.email!),
              // if (dao.website != null) _infoRow(Icons.language, dao.website!),
              // if (dao.fax != null) _infoRow(Icons.print, dao.fax!),
              // if (dao.addressNp != null)
              //   _infoRow(Icons.location_on, dao.addressNp!),

              // SizedBox(height: 24.h),
              // if (dao.slogan != null && dao.slogan!.isNotEmpty)
              //   Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       _sectionTitle('Slogan'),
              //       Container(
              //         padding: EdgeInsets.all(12.w),
              //         decoration: BoxDecoration(
              //           color: Colors.teal.shade50,
              //           borderRadius: BorderRadius.circular(12),
              //         ),
              //         child: Row(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             const Icon(Icons.format_quote, color: Colors.teal),
              //             SizedBox(width: 6.w),
              //             Expanded(
              //               child: Text(
              //                 dao.slogan!,
              //                 style: TextStyle(
              //                   fontStyle: FontStyle.italic,
              //                   fontSize: 14.sp,
              //                   color: Colors.teal.shade900,
              //                 ),
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),

              // if (dao.description != null && dao.description!.isNotEmpty)
              //   Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       SizedBox(height: 24.h),
              //       _sectionTitle('About'),
              //       Text(
              //         dao.description!,
              //         style:
              //             TextStyle(fontSize: 14.sp, color: Colors.black87),
              //       ),
              //     ],
              //   ),

              // SizedBox(height: 30.h),
              // Row(
              //   children: [
              //     if (dao.wardHead?.mobile != null)
              //       Expanded(
              //         child: ElevatedButton.icon(
              //           style: ElevatedButton.styleFrom(
              //             backgroundColor: Colors.teal,
              //             foregroundColor: Colors.white,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(10),
              //             ),
              //           ),
              //           onPressed: () {
              //             launchUrl(
              //                 Uri.parse('tel:${dao.wardHead!.mobile!}'));
              //           },
              //           icon: const Icon(Icons.call),
              //           label: const Text('Call'),
              //         ),
              //       ),
              //     SizedBox(width: 10.w),
              //     if (dao.email != null)
              //       Expanded(
              //         child: ElevatedButton.icon(
              //           style: ElevatedButton.styleFrom(
              //             backgroundColor: Colors.blueGrey,
              //             foregroundColor: Colors.white,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(10),
              //             ),
              //           ),
              //           onPressed: () {
              //             launchUrl(Uri.parse('mailto:${dao.email!}'));
              //           },
              //           icon: const Icon(Icons.email_outlined),
              //           label: const Text('Email'),
              //         ),
              //       ),
              //   ],
              // ),
            ],
          );
        },
      ),
    );
  }

  Widget _infoRow(IconData icon, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primaryColor.lightModeColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 14.sp),
              overflow: TextOverflow.ellipsis,
            ),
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
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: Colors.teal.shade700,
        ),
      ),
    );
  }
}
