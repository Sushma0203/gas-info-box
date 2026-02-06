// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:sthaniya/app/appbar/mero_palika_appbar.dart';
// import 'package:sthaniya/core/route/routes.dart';
// import 'package:sthaniya/core/services/app_localization_service.dart';
// import 'package:sthaniya/core/services/naviagtion_service.dart';
// import 'package:sthaniya/core/services/service_locator.dart';
// import 'package:sthaniya/features/e_sifarish/bloc/relative_information_bloc/relative_information_bloc.dart';
// import 'package:sthaniya/features/e_sifarish/model/profile_model/profile_model.dart';
// import 'package:sthaniya/features/e_sifarish/screen/profile_screen/update_my_profile_info.dart';
// import 'package:sthaniya/features/e_sifarish/widget/relative_info_item_view.dart';
// import 'package:sthaniya/widgets/custom_floating_action_btn.dart';
// import 'package:sthaniya/widgets/custom_loading_view.dart';
// import 'package:sthaniya/widgets/custom_no_data_found.dart';
// import 'package:sthaniya/widgets/error_view.dart';
// import 'package:sthaniya/widgets/refresh_widget.dart';

// class SifarishFamilyScreen extends StatefulWidget {
//   const SifarishFamilyScreen({super.key});

//   @override
//   State<SifarishFamilyScreen> createState() => _SifarishFamilyScreenState();
// }

// class _SifarishFamilyScreenState extends State<SifarishFamilyScreen> {
//   @override
//   void initState() {
//     if (BlocProvider.of<RelativeInformationBloc>(context).state.status !=
//         RelativeInfoStatus.success) {
//       _fetchRelativeInfo(isRefresh: true);
//     }

//     super.initState();
//   }

//   void _fetchRelativeInfo({bool isRefresh = false}) {
//     BlocProvider.of<RelativeInformationBloc>(context)
//       // ..add(LoadingEvent())
//       ..add(FetchRelativeInfoEvent(isRefresh: isRefresh));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: RefreshWidget(
//         onPulled: () {
//           _fetchRelativeInfo();
//         },
//         child: Scaffold(
//           appBar: MeroPalikaAppBar(
//             title: l10.family_member,
//             showNotification: false,
//           ),
//           body: BlocBuilder<RelativeInformationBloc, RelativeInfoStateImp>(
//             builder: (context, state) {
//               if (state.status == RelativeInfoStatus.loading ||
//                   state.status == RelativeInfoStatus.initial) {
//                 return LoadingView();
//               } else if (state.status == RelativeInfoStatus.success &&
//                   state.relativesDataModel.isNotEmpty) {
//                 return Stack(
//                   children: [
//                     ListView.builder(
//                         padding: EdgeInsets.only(bottom: 60.h),
//                         itemCount: state.relativesDataModel.length,
//                         itemBuilder: (context, index) {
//                           return RelativeInfoItemView(
//                             relativeModel: state.relativesDataModel[index],
//                           );
//                         }),
//                     Padding(
//                       padding: EdgeInsets.all(10.h),
//                       child: Align(
//                         alignment: Alignment.bottomRight,
//                         child: CustomFloatingActionBtn(
//                           maxWidth: 120.w,
//                           title: l10.add_parents,
//                           onPressed: () {
//                             locator<NavigationService>().navigateTo(
//                               Routes.updateMyprofileRoute,
//                               arguments: UpdateprofileScreenModel(
//                                 profileDataModel: ProfileDataModel(),
//                                 isAddRelative: true,
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               } else if (state.status == RelativeInfoStatus.failure) {
//                 return ErrorView(
//                   errorText: state.failure?.message ?? l10.somethingWrong,
//                   onBtnTryAgainClick: () {
//                     _fetchRelativeInfo();
//                   },
//                 );
//               } else if (state.status == RelativeInfoStatus.success &&
//                   state.relativesDataModel.isEmpty) {
//                 return Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     NoDataFoundView(),
//                     Padding(
//                       padding: EdgeInsets.all(10.h),
//                       child: Align(
//                         alignment: Alignment.bottomRight,
//                         child: CustomFloatingActionBtn(
//                           maxWidth: 120.w,
//                           title: l10.add_parents,
//                           onPressed: () {
//                             locator<NavigationService>().navigateTo(
//                               Routes.updateMyprofileRoute,
//                               arguments: UpdateprofileScreenModel(
//                                 profileDataModel: ProfileDataModel(),
//                                 isAddRelative: true,
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               } else {
//                 return SizedBox.shrink();
//               }
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
