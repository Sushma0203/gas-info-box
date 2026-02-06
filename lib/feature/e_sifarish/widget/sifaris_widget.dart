// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class ESifarisModel {
//   final String assetName;
//   final String title;
//   final String routes;

//   ESifarisModel({
//     required this.assetName,
//     required this.title,
//     required this.routes,
//   });
// }

// class ESifarisScreenWidget extends StatefulWidget {
//   const ESifarisScreenWidget({super.key});

//   @override
//   State<ESifarisScreenWidget> createState() => _ESifarisScreenWidgetState();
// }

// class _ESifarisScreenWidgetState extends State<ESifarisScreenWidget> {
//   final ValueNotifier<bool> _isMoreValue = ValueNotifier<bool>(false);
//   List<ESifarisModel> eSifarisList = [
//     ESifarisModel(
//       assetName: AppAssets.taxSifaris,
//       title: AppConstants.taxSifaris,
//       routes: '',
//     ),
//     ESifarisModel(
//       assetName: AppAssets.citizenshipSifaris,
//       title: AppConstants.citizenSifaris,
//       routes: '',
//     ),
//     ESifarisModel(
//       assetName: AppAssets.electricitySifaris,
//       title: AppConstants.electricitySifaris,
//       routes: '',
//     ),
//     ESifarisModel(
//       assetName: AppAssets.hospitalSifaris,
//       title: AppConstants.hospitalSifaris,
//       routes: '',
//     ),
//     ESifarisModel(
//       assetName: AppAssets.malpotSifaris,
//       title: AppConstants.malPotSifaris,
//       routes: Routes.malpotSifarisRoute,
//     ),
//     ESifarisModel(
//       assetName: AppAssets.courtSifaris,
//       title: AppConstants.courtSifaris,
//       routes: '',
//     ),
//     ESifarisModel(
//       assetName: AppAssets.taxSifaris,
//       title: AppConstants.taxSifaris,
//       routes: '',
//     ),
//     ESifarisModel(
//       assetName: AppAssets.citizenshipSifaris,
//       title: AppConstants.citizenSifaris,
//       routes: '',
//     )
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder(
//       valueListenable: _isMoreValue,
//       builder: (context, moreValue, _) {
//         return Column(
//           children: [
//             GridView.builder(
//               physics: ScrollPhysics(),
//               shrinkWrap: true,
//               itemCount: (!moreValue && (eSifarisList.length > 6))
//                   ? 6
//                   : eSifarisList.length,
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 10.w,
//                 mainAxisSpacing: 10.h,
//                 childAspectRatio: 170.w / 145.h,
//               ),
//               itemBuilder: ((context, index) {
//                 ESifarisModel model = eSifarisList[index];
//                 return _eSifarisItem(
//                     assetName: model.assetName,
//                     title: model.title,
//                     routes: model.routes,
//                     context: context);
//               }),
//             ),
//             28.verticalSpace,
//             InkWell(
//               onTap: () {
//                 _isMoreValue.value = !_isMoreValue.value;
//               },
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 8.w),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(4.0.r),
//                   color: Color(0x00368E).withOpacity(0.1),
//                 ),
//                 child: Text(
//                   !moreValue ? l10.view_more : l10.view_less,
//                   style: Theme.of(context).textTheme.bodyMedium!.copyWith(
//                         fontSize: 15.sp,
//                         color: AppColors.primaryColor,
//                       ),
//                 ),
//               ),
//             )
//           ],
//         );
//       },
//     );
//   }
// }

// _eSifarisItem({
//   required BuildContext context,
//   required String assetName,
//   required String title,
//   required String routes,
// }) {
//   return InkWell(
//     onTap: () {
//       if (routes != "") {
//         locator<NavigationService>().navigateTo(routes);
//       }
//     },
//     child: Container(
//       decoration: BoxDecoration(
//           color: AppColors.whiteColor,
//           borderRadius: BorderRadius.circular(8).r,
//           boxShadow: [
//             BoxShadow(
//                 blurRadius: 32,
//                 offset: Offset(4.w, 4.h),
//                 color: AppColors.blackColor.withOpacity(0.075))
//           ]),
//       padding: EdgeInsets.symmetric(vertical: 22.h),
//       child: Column(
//         children: [
//           Image.asset(
//             assetName,
//             height: 60.h,
//             width: 60.w,
//           ),
//           SizedBox(
//             height: 8.h,
//           ),
//           Text(
//             title,
//             style: Theme.of(context)
//                 .textTheme
//                 .titleLarge!
//                 .copyWith(fontWeight: FontWeight.w400),
//           )
//         ],
//       ),
//     ),
//   );
// }
