// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:sthaniya/app/appbar/mero_palika_appbar.dart';
// import 'package:sthaniya/core/constants/app_colors.dart';
// import 'package:sthaniya/core/services/app_localization_service.dart';
// import 'package:sthaniya/core/services/naviagtion_service.dart';
// import 'package:sthaniya/core/services/service_locator.dart';
// import 'package:sthaniya/features/e_sifarish/bloc/profile_info_bloc/profile_bloc.dart';
// import 'package:sthaniya/features/e_sifarish/model/profile_model/profile_model.dart';
// import 'package:sthaniya/features/e_sifarish/screen/profile_screen/update_my_profile_info.dart';
// import 'package:sthaniya/widgets/custom_card_view.dart';
// import 'package:sthaniya/widgets/custom_floating_action_btn.dart';
// import 'package:sthaniya/widgets/custom_loading_view.dart';
// import 'package:sthaniya/widgets/custom_no_data_found.dart';

// import '../../../../core/app_util/get_shared_prefs_data.dart';
// import '../../../../core/route/routes.dart';
// import '../../../../widgets/error_view.dart';

// class SifarishPersonalScreen extends StatefulWidget {
//   const SifarishPersonalScreen({super.key});

//   @override
//   State<SifarishPersonalScreen> createState() => _SifarishPersonalScreenState();
// }

// class _SifarishPersonalScreenState extends State<SifarishPersonalScreen> {
//   @override
//   void initState() {
//     if (BlocProvider.of<ProfileBloc>(context).state.status !=
//         ProfileStatus.success) {
//       _fetchProfile();
//     }

//     super.initState();
//   }

//   void _fetchProfile() {
//     BlocProvider.of<ProfileBloc>(context).add(ProfileInfoFetchEvent());
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: MeroPalikaAppBar(
//         title: l10.personal,
//         showNotification: false,
//       ),
//       body: BlocBuilder<ProfileBloc, ProfileState>(
//         builder: (context, state) {
//           if (state.status == ProfileStatus.success) {
//             return Stack(
//               children: [
//                 _buildUserProfileInfo(state.profileModel),
//                 Padding(
//                   padding: EdgeInsets.all(10.h),
//                   child: Align(
//                     alignment: Alignment.bottomRight,
//                     child: CustomFloatingActionBtn(
//                       maxWidth: 150.w,
//                       title: l10.complete_profile,
//                       onPressed: () {
//                         locator<NavigationService>().navigateTo(
//                           Routes.updateMyprofileRoute,
//                           arguments: UpdateprofileScreenModel(
//                               profileDataModel: state.profileModel,
//                               isPersonal: true),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           } else if (state.status == ProfileStatus.success &&
//               state.profileModel.applicantId == null) {
//             return NoDataFoundView();
//           } else if (state.status == ProfileStatus.failure) {
//             return ErrorView(
//               errorText: state.failure?.message ?? l10.somethingWrong,
//               onBtnTryAgainClick: () {
//                 _fetchProfile();
//               },
//             );
//           } else {
//             return LoadingView();
//           }
//         },
//       ),
//     );
//   }

//   Widget _buildUserProfileInfo(ProfileDataModel model) {
//     bool isEnglish = SharedPrefsData.getLanguage ?? false;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         CustomCardView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               _buildKeyValue(
//                   key: l10.fullName,
//                   value: isEnglish
//                       ? "${model.firstNameEn ?? '-'} ${model.middleNameEn ?? ''} ${model.lastNameEn ?? '-'}"
//                       : "${model.firstNameNp ?? '-'} ${model.middleNameNp ?? ''} ${model.lastNameNp ?? model.lastNameEn ?? '-'}"),
//               4.verticalSpace,
//               _buildKeyValue(
//                 key: l10.email,
//                 value: model.email ?? '-',
//               ),
//               4.verticalSpace,
//               _buildKeyValue(
//                 key: l10.tax_payer_code,
//                 value: model.taxpayerCode ?? '--',
//               ),
//               4.verticalSpace,
//               _buildKeyValue(
//                 key: l10.new_tax_payer_code,
//                 value: (model.newIid ?? '--').toString(),
//               ),
//               4.verticalSpace,
//               _buildKeyValue(
//                 key: l10.gender,
//                 value: model.genderId == 1
//                     ? l10.genderMale
//                     : model.genderId == 2
//                         ? l10.genderFemale
//                         : l10.genderOthers,
//               ),
//               4.verticalSpace,
//               _buildKeyValue(
//                 key: l10.dob_bs,
//                 value: model.dobBs ?? '--',
//               ),
//               4.verticalSpace,
//               _buildKeyValue(
//                 key: l10.mobile_number,
//                 value: model.mobiles ?? '-',
//               ),
//               _buildKeyValue(
//                 key: l10.birth_location,
//                 value:
//                     (isEnglish ? model.birthLocationEn : model.birthLocation) ??
//                         '-',
//               ),
//               _buildKeyValue(
//                 key: l10.marital_status,
//                 value: checkMaritalStatus(data: model),
//               ),
//               _buildKeyValue(
//                 key: l10.citizenship_number,
//                 value: model.citizenshipNumber ?? '--',
//               ),
//               _buildKeyValue(
//                 key: l10.citizen_issued_date,
//                 value: model.citizenshipIssuedDateBs ?? '--',
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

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

// checkMaritalStatus({required ProfileDataModel data}) {
//   switch (data.maritalStatus) {
//     case 1:
//       return l10.unknown;
//     case 2:
//       return l10.married;
//     case 3:
//       return l10.single;
//     case 4:
//       return l10.others;
//     default:
//       return "--";
//   }
// }
