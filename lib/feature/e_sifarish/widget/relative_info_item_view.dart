// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
// import 'package:gas_flutter/core/config/shared_preference_config.dart';
// import 'package:gas_flutter/core/di/di_injectable.dart';
// import 'package:gas_flutter/core/localization/l10.dart';
// import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';

// import '../../../core/constants/app_colors.dart';
// import '../model/profile_model/profile_model.dart';

// class RelativeInfoItemView extends StatefulWidget {
//   final ProfileDataModel relativeModel;
//   const RelativeInfoItemView({super.key, required this.relativeModel});

//   @override
//   State<RelativeInfoItemView> createState() => _RelativeInfoItemViewState();
// }

// class _RelativeInfoItemViewState extends State<RelativeInfoItemView> {
//   @override
//   Widget build(BuildContext context) {
//     return ShadowBorderContainer(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _buildKeyValue(
//             key: 'Full Name',
//             value: (isEnglish
//                     ? widget.relativeModel.fullNameEn
//                     : widget.relativeModel.fullNameNp) ??
//                 '--',
//           ),
//           _buildKeyValue(
//             key: 'Relation Type',
//             value: (isEnglish
//                     ? widget.relativeModel.relations
//                     : widget.relativeModel.relation) ??
//                 '--',
//           ),
//           _buildKeyValue(
//             key: '',
//             value: widget.relativeModel.citizenshipNo != null
//                 ? checkLangAndSetNum(widget.relativeModel.citizenshipNo)
//                 : '--',
//           ),
//           _buildKeyValue(
//             key: l10.house_block_no,
//             value: widget.relativeModel.permanentHouseNo != null
//                 ? checkLangAndSetNum(widget.relativeModel.permanentHouseNo)
//                 : '--',
//           ),
//           _buildKeyValue(
//             key: l10.tole_marg,
//             value: widget.relativeModel.permanentStreetNameEn ??
//                 widget.relativeModel.permanentStreetName ??
//                 "",
//           ),
//           10.verticalSpace,
//           EditDeleteButton(
//             onEdit: () {
//               locator<NavigationService>().navigateTo(
//                 Routes.updateMyprofileRoute,
//                 arguments: UpdateprofileScreenModel(
//                   profileDataModel: widget.relativeModel,
//                   isRelative: true,
//                 ),
//               );
//             },
//             onDelete: () {},
//           )
//         ],
//       ),
//     );
//   }

//   // Widget _buildEditDelButton() {
//   //   return Row(
//   //     mainAxisAlignment: MainAxisAlignment.end,
//   //     children: [
//   //       _buildIconButon(
//   //         isEdit: true,
//   //         onPressed: () {
//   //           locator<NavigationService>().navigateTo(
//   //             Routes.updateMyprofileRoute,
//   //             arguments: UpdateprofileScreenModel(
//   //               profileDataModel: widget.relativeModel,
//   //               isRelative: true,
//   //             ),
//   //           );
//   //         },
//   //       ),
//   //       10.horizontalSpace,
//   //       _buildIconButon(
//   //         isEdit: false,
//   //         onPressed: () {},
//   //       ),
//   //     ],
//   //   );
//   // }

//   // Widget _buildIconButon(
//   //     {required bool isEdit, required VoidCallback onPressed}) {
//   //   return InkWell(
//   //     radius: 25.r,
//   //     onTap: onPressed,
//   //     child: Container(
//   //       padding: EdgeInsets.all(6.r),
//   //       decoration: BoxDecoration(
//   //         borderRadius: BorderRadius.circular(8.r),
//   //         color: isEdit ? AppColors.successColor : AppColors.errorColor,
//   //       ),
//   //       child: Icon(
//   //         isEdit ? Icons.edit : Icons.delete,
//   //         color: AppColors.whiteColor,
//   //         size: 17.sp,
//   //       ),
//   //     ),
//   //   );
//   // }

//   Widget _buildKeyValue({required String key, required String value}) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           '$key :',
//           style: Theme.of(context).textTheme.bodyMedium!.copyWith(
//                 fontSize: 13.sp,
//                 color: AppColors.blackColor,
//               ),
//         ),
//         Text(
//           value,
//         ),
//       ],
//     );
//   }
// }
