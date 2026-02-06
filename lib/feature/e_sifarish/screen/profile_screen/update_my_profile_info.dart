// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import 'package:sthaniya/app/appbar/mero_palika_appbar.dart';
// import 'package:sthaniya/core/app_util/app_utils.dart';
// import 'package:sthaniya/core/constants/app_colors.dart';
// import 'package:sthaniya/core/constants/app_constants.dart';
// import 'package:sthaniya/core/constants/type_def.dart';
// import 'package:sthaniya/core/services/app_localization_service.dart';
// import 'package:sthaniya/core/services/naviagtion_service.dart';
// import 'package:sthaniya/core/services/service_locator.dart';
// import 'package:sthaniya/features/auth/repo/reg_repo.dart';
// import 'package:sthaniya/features/link_services/model/gender_model.dart';
// import 'package:sthaniya/features/link_services/model/link_post_model.dart';
// import 'package:sthaniya/features/e_sifarish/bloc/profile_info_bloc/profile_bloc.dart';
// import 'package:sthaniya/features/e_sifarish/bloc/relative_information_bloc/relative_information_bloc.dart';
// import 'package:sthaniya/features/e_sifarish/model/profile_model/relation_model.dart';
// import 'package:sthaniya/features/e_sifarish/repo/sifaris_profile_repo.dart';
// import 'package:sthaniya/widgets/custom_ad_bs_datefield_widget.dart';
// import 'package:sthaniya/widgets/global_dropdowns/old_address_dropdown/old_district_dropdown.dart';
// import 'package:sthaniya/widgets/global_dropdowns/old_address_dropdown/old_local_body_dropdown.dart';
// import 'package:sthaniya/widgets/global_dropdowns/old_address_dropdown/zone_dropdown.dart';
// import 'package:sthaniya/widgets/new_address_dropdown/district_dropdown.dart';
// import 'package:sthaniya/widgets/new_address_dropdown/munci_dropdown.dart';
// import 'package:sthaniya/widgets/new_address_dropdown/province_dropdown.dart';
// import 'package:sthaniya/widgets/custom_button.dart';
// import 'package:sthaniya/widgets/custom_date_field.dart';
// import 'package:sthaniya/widgets/custom_drop_down.dart';
// import 'package:sthaniya/widgets/screen_padding.dart';
// import 'package:sthaniya/widgets/username_text_form_fields.dart';

// import '../../../../widgets/custom_text_form_field.dart';
// import '../../model/profile_model/profile_model.dart';

// class UpdateprofileScreenModel {
//   final bool isPersonal;
//   final bool isRelative;
//   final bool isAddRelative;
//   final ProfileDataModel profileDataModel;
//   UpdateprofileScreenModel({
//     this.isPersonal = false,
//     this.isRelative = false,
//     this.isAddRelative = false,
//     required this.profileDataModel,
//   });
// }

// class UpdateMyProfileDetailScreen extends StatefulWidget {
//   final UpdateprofileScreenModel model;
//   const UpdateMyProfileDetailScreen({super.key, required this.model});

//   @override
//   State<UpdateMyProfileDetailScreen> createState() =>
//       _UpdateMyProfileDetailScreenState();
// }

// class _UpdateMyProfileDetailScreenState
//     extends State<UpdateMyProfileDetailScreen> {
//   GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   TextEditingController firstNameNp = TextEditingController();
//   TextEditingController middleNameNp = TextEditingController();
//   TextEditingController lastNameNp = TextEditingController();
//   TextEditingController firstName = TextEditingController();
//   TextEditingController middleName = TextEditingController();
//   TextEditingController lastName = TextEditingController();
//   TextEditingController dobInBs = TextEditingController();
//   TextEditingController dobInAD = TextEditingController();
//   TextEditingController email = TextEditingController();
//   TextEditingController birthPlace = TextEditingController();
//   TextEditingController pCurrentWardNo = TextEditingController();
//   TextEditingController pSabikWardNo = TextEditingController();

//   TextEditingController pStreetAddress = TextEditingController();
//   TextEditingController pHouseNo = TextEditingController();
//   TextEditingController tCurrentWardNo = TextEditingController();
//   TextEditingController tSabikWardNo = TextEditingController();

//   TextEditingController tStreetAddress = TextEditingController();
//   TextEditingController tHouseNo = TextEditingController();
//   TextEditingController phone = TextEditingController();
//   TextEditingController deathDate = TextEditingController();

//   ValueNotifier<List<RelationListModel>> _relationList = ValueNotifier([]);
//   ValueNotifier<RelationListModel> _selectedrelation =
//       ValueNotifier(RelationListModel());
//   ValueNotifier<List<GenderModel>> _genderList = ValueNotifier([]);
//   ValueNotifier<GenderModel> _selectedGender =
//       ValueNotifier<GenderModel>(GenderModel());
//   ValueNotifier<bool> _isDeathStatus = ValueNotifier<bool>(false);
//   ValueNotifier<bool> _showTemp = ValueNotifier<bool>(false);
//   ValueNotifier<bool> _markTemp = ValueNotifier<bool>(false);
//   List<bool> deathStatuslist = [true, false];

//   ///====== Address ================
//   final ValueNotifier<int> pProvinceId = ValueNotifier<int>(0);
//   final ValueNotifier<int> pDistrictId = ValueNotifier<int>(0);
//   final ValueNotifier<int> pMunciId = ValueNotifier<int>(0);
//   // for sabik addresses
//   final ValueNotifier<int> spZonalId = ValueNotifier(0);
//   final ValueNotifier<int> spDistrictId = ValueNotifier(0);
//   final ValueNotifier<int> spMunciId = ValueNotifier(0);

//   final ValueNotifier<int> tProvinceId = ValueNotifier<int>(0);
//   final ValueNotifier<int> tDistrictId = ValueNotifier<int>(0);
//   final ValueNotifier<int> tmunciId = ValueNotifier<int>(0);

//   final ValueNotifier<int> stZonalId = ValueNotifier<int>(0);
//   final ValueNotifier<int> stDistrictId = ValueNotifier<int>(0);
//   final ValueNotifier<int> stmunciId = ValueNotifier<int>(0);

//   @override
//   void initState() {
//     setValue();
//     getData();
//     _getRelationList();

//     super.initState();
//   }

//   void _getRelationList() async {
//     SifarisRepo pRepo = SifarisRepo();
//     BlocFutureType localBodyResp = await pRepo.fetchRelationList();
//     localBodyResp.fold((l) {
//       List<dynamic> lData = l['data'];
//       if (lData.isNotEmpty) {
//         List<RelationListModel> lList = [];
//         for (var i in lData) {
//           lList.add(RelationListModel.fromJson(i));
//         }
//         _relationList.value = lList;
//       }

//       if (_relationList.value.isNotEmpty) {
//         for (var i in _relationList.value) {
//           if (i.id == widget.model.profileDataModel.relationId) {
//             _selectedrelation.value = i;
//           }
//         }
//       }
//     }, (r) => null);
//   }

//   void getData() async {
//     RegistrationRepo repo = RegistrationRepo();
//     _genderList.value = await repo.fetchGendersApi();

//     if (_genderList.value.isNotEmpty) {
//       for (var i in _genderList.value) {
//         if (i.id == widget.model.profileDataModel.genderId) {
//           _selectedGender.value = i;
//         }
//       }
//     }
//   }

//   void setValue() {
//     ProfileDataModel model = widget.model.profileDataModel;
//     firstName.text = model.firstNameEn ?? '';
//     middleName.text = model.middleNameEn ?? '';
//     lastName.text = model.lastNameEn ?? '';
//     firstNameNp.text = model.firstNameNp ?? '';
//     middleNameNp.text = model.middleNameNp ?? '';
//     lastNameNp.text = model.lastNameNp ?? '';
//     dobInBs.text = model.dobBs ?? '';
//     dobInAD.text = model.dobAd ?? '';
//     email.text = model.email ?? '';
//     birthPlace.text = model.birthLocation ?? '';
//     pCurrentWardNo.text = model.permanentWardNo != null
//         ? (model.permanentWardNo ?? '').toString()
//         : "";
//     pStreetAddress.text = model.permanentStreetName ?? '';
//     pHouseNo.text = model.permanentHouseNo ?? '';
//     phone.text = model.mobiles ?? '';
//     pCurrentWardNo.text = model.newPermanentWardNo != null
//         ? (model.newPermanentWardNo ?? '').toString()
//         : (model.permanentWardNo ?? "").toString();
//     tCurrentWardNo.text = (model.newTempWardNo ?? "").toString();
//     tStreetAddress.text = model.tempStreetName ?? '';
//     tHouseNo.text = (model.tempHouseNo ?? "").toString();

//     pProvinceId.value = model.newPermanentProvinceId ?? 0;
//     pDistrictId.value = model.newPermanentDistrictId ?? 0;
//     pMunciId.value = model.newPermanentVdcMunId ?? 0;
//     tProvinceId.value =
//         model.newTempProvinceId != null ? model.newTempProvinceId : 0;
//     tDistrictId.value =
//         model.newTempDistrictId != null ? model.newTempDistrictId : 0;
//     tmunciId.value = model.newTempVdcMunId != null ? model.newTempVdcMunId : 0;

//     //sabik address auto load

//     spZonalId.value = model.permanentZoneId ?? 0;
//     spDistrictId.value = model.permanentDistrictId ?? 0;
//     spMunciId.value = model.permanentVdcMunId ?? 0;
//     pSabikWardNo.text = (model.permanentWardNo ?? "0").toString();

//     stZonalId.value = model.tempZoneId ?? 0;
//     stDistrictId.value = model.tempDistrictId ?? 0;
//     stmunciId.value = model.tempVdcMunId ?? 0;
//     tSabikWardNo.text = (model.tempWardNo ?? '').toString();

//     if (widget.model.profileDataModel.newTempProvinceId != null ||
//         widget.model.profileDataModel.tempDistrictId != null ||
//         widget.model.profileDataModel.tempVdcMunId != null ||
//         widget.model.profileDataModel.newTempDistrictId != null ||
//         widget.model.profileDataModel.newTempVdcMunId != null) {
//       _showTemp.value = true;
//     }
//   }

//   String getTitle() {
//     String title = '';
//     if (widget.model.isPersonal) {
//       title = l10.update_profile;
//     } else if (widget.model.isRelative) {
//       title = l10.updateRelativeInfo;
//     } else if (widget.model.isAddRelative) {
//       title = l10.addRelative;
//     }
//     return title;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: MeroPalikaAppBar(
//         showBackButton: true,
//         showNotification: false,
//         title: getTitle(),
//       ),
//       body: BlocListener<ProfileBloc, ProfileStateImp>(
//         listener: (context, state) {
//           if (state.status == ProfileStatus.updated) {
//             showSuccessToast(msg: "Successfully Updated");
//             locator<NavigationService>().goBack();
//             context.read<ProfileBloc>()
//               ..add(LoadingProfileEvent())
//               ..add(ProfileInfoFetchEvent());
//           }
//         },
//         child: BlocListener<RelativeInformationBloc, RelativeInformationState>(
//           listener: (context, state) {
//             if (state.status == RelativeInfoStatus.added ||
//                 state.status == RelativeInfoStatus.updated) {
//               showSuccessToast(msg: "Successfully Updated");
//               locator<NavigationService>().goBack();
//               context
//                   .read<RelativeInformationBloc>()
//                   .add(FetchRelativeInfoEvent());
//             }
//           },
//           child: SingleChildScrollView(
//             child: ScreenPadding(
//               child: Form(
//                 key: _formKey,
//                 child: ValueListenableBuilder(
//                     valueListenable: _showTemp,
//                     builder: (context, showtTemp, _) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           10.verticalSpace,
//                           UsernameTextFormField(
//                             firstNameController: firstNameNp,
//                             middleNameController: middleNameNp,
//                             lastNameController: lastNameNp,
//                             needValidation: true,
//                             allowOnlyNepaliText: true,
//                             label1: l10.firstName,
//                             label2: l10.middleName,
//                             label3: l10.lastName,
//                           ),
//                           10.verticalSpace,
//                           UsernameTextFormField(
//                             firstNameController: firstName,
//                             middleNameController: middleName,
//                             lastNameController: lastName,
//                             needValidation: true,
//                             label1: "First",
//                             label2: "Middle",
//                             label3: "Last",
//                           ),
//                           10.verticalSpace,
//                           ValueListenableBuilder(
//                               valueListenable: _selectedGender,
//                               builder: (context, selectedgender, _) {
//                                 return ValueListenableBuilder(
//                                   builder: (context, genderList, _) {
//                                     return CustomDropDown<GenderModel>(
//                                       label: l10.gender,
//                                       items: genderList,
//                                       selectedItems: selectedgender.id != null
//                                           ? selectedgender
//                                           : null,
//                                       onChanged: (value) {
//                                         _selectedGender.value = value;
//                                       },
//                                       itemAsString: (item) => isLanguageEnglish
//                                           ? item.nameEn ?? ""
//                                           : item.nameNp ?? "",
//                                     );
//                                   },
//                                   valueListenable: _genderList,
//                                 );
//                               }),
//                           10.verticalSpace,
//                           CustomTextFormField(
//                             controller: email,
//                             label: l10.email,
//                             needvalidate:
//                                 widget.model.isAddRelative ? false : true,
//                           ),
//                           10.verticalSpace,
//                           CustomTextFormField(
//                             controller: phone,
//                             label: l10.phone_number,
//                             needvalidate:
//                                 widget.model.isAddRelative ? false : true,
//                             maxLength: 10,
//                           ),
//                           // 10.verticalSpace,
//                           // CustomDateField(
//                           //   dateController: dobInBs,
//                           //   labelText: l10.dob_bs,
//                           //   validate: true,
//                           //   // widget.model.isAddRelative ? false : true,
//                           // ),
//                           // 10.verticalSpace,
//                           // CustomDateField(
//                           //   dateController: dobInAD,
//                           //   labelText: l10.bod_ad,
//                           //   validate: widget.model.isAddRelative ? false : true,
//                           // ),
//                           CustomAdBsDateFieldWidget(
//                             adController: dobInAD,
//                             bsController: dobInBs,
//                             adLabel: l10.bod_ad,
//                             bsLabel: l10.dob_bs,
//                             validateAd:
//                                 widget.model.isAddRelative ? false : true,
//                             validateBs: true,
//                           ),
//                           10.verticalSpace,
//                           CustomTextFormField(
//                             controller: birthPlace,
//                             label: l10.birth_location,
//                             needvalidate:
//                                 widget.model.isAddRelative ? false : true,
//                           ),

//                           10.verticalSpace,
//                           Visibility(
//                               visible: widget.model.isAddRelative ||
//                                   widget.model.isRelative,
//                               child: Column(
//                                 children: [
//                                   ValueListenableBuilder(
//                                       valueListenable: _selectedrelation,
//                                       builder: (context, selectedRelation, _) {
//                                         return ValueListenableBuilder(
//                                           builder: (context, relationList, _) {
//                                             return CustomDropDown<
//                                                     RelationListModel>(
//                                                 label: l10.relation,
//                                                 items: relationList,
//                                                 validate: (widget
//                                                         .model.isAddRelative ||
//                                                     widget.model.isRelative),
//                                                 selectedItems:
//                                                     selectedRelation.id != null
//                                                         ? selectedRelation
//                                                         : null,
//                                                 onChanged: (value) {
//                                                   _selectedrelation.value =
//                                                       value;
//                                                 },
//                                                 itemAsString: (item) =>
//                                                     // isLanguageEnglish
//                                                     //     ? item.nameEn ?? ""
//                                                     //     : item.nameNp ?? "",
//                                                     "${item.nameNp ?? ""}(${item.nameEn ?? ""})");
//                                           },
//                                           valueListenable: _relationList,
//                                         );
//                                       }),
//                                   10.verticalSpace,
//                                   ValueListenableBuilder(
//                                       valueListenable: _isDeathStatus,
//                                       builder:
//                                           (context, selectedDeathStatus, _) {
//                                         return Column(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             CustomDropDown<bool>(
//                                               label: l10.deathStatus,
//                                               items: deathStatuslist,
//                                               validate: false,
//                                               // (widget.model.isAddRelative ||
//                                               //     widget.model.isRelative),
//                                               onChanged: (value) {
//                                                 _isDeathStatus.value = value;
//                                               },
//                                               itemAsString: (item) =>
//                                                   isLanguageEnglish
//                                                       ? ((item == true)
//                                                           ? "True"
//                                                           : "false")
//                                                       : (item == false)
//                                                           ? "False"
//                                                           : "True",
//                                             ),
//                                             10.verticalSpace,
//                                             Visibility(
//                                               visible: selectedDeathStatus,
//                                               child: CustomDateField(
//                                                 dateController: deathDate,
//                                                 labelText: l10.dodInBs,
//                                                 validate: _isDeathStatus.value,
//                                               ),
//                                             ),
//                                           ],
//                                         );
//                                       }),
//                                   10.verticalSpace,
//                                 ],
//                               )),
//                           Row(
//                             children: [
//                               Text(l10.permanentAddress,
//                                   style:
//                                       Theme.of(context).textTheme.titleLarge),
//                               10.horizontalSpace,
//                               Spacer(),
//                               Text(
//                                 l10.tempAddress,
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .bodyMedium!
//                                     .copyWith(color: AppColors.blackColor),
//                               ),
//                               Checkbox(
//                                 activeColor: AppColors.primaryColor,
//                                 value: showtTemp,
//                                 onChanged: (value) {
//                                   _showTemp.value = value ?? false;
//                                 },
//                               )
//                             ],
//                           ),
//                           10.verticalSpace,
//                           Text(
//                             l10.sabik_address,
//                             style: Theme.of(context).textTheme.titleSmall,
//                           ),
//                           5.h.verticalSpace,
//                           ZoneDropdown(
//                               zoneId: spZonalId.value,
//                               onValue: (val) {
//                                 spZonalId.value = val;
//                               }),
//                           OldDistrictDropdown(
//                             districtId: spDistrictId.value,
//                             onValue: (val) {
//                               spDistrictId.value = val;
//                             },
//                           ),
//                           OldLocalBodyDropdown(
//                             localBodyId: spMunciId.value,
//                             onValue: (val) {
//                               spMunciId.value = val;
//                             },
//                           ),
//                           CustomTextFormField(
//                             controller: pSabikWardNo,
//                             label: l10.wardNo,
//                             needvalidate: true,
//                           ),
//                           20.h.verticalSpace,
//                           Text(
//                             l10.currentAddress,
//                             style: Theme.of(context).textTheme.titleSmall,
//                           ),
//                           5.h.verticalSpace,
//                           ProvinceDropDown(
//                             provinceId: pProvinceId.value,
//                             onValue: (value) {
//                               pProvinceId.value = value;
//                             },
//                           ),
//                           10.verticalSpace,
//                           DistrictDropDown(
//                             districtId: pDistrictId.value,
//                             enabled: true,
//                             onValue: (value) {
//                               pDistrictId.value = value;
//                             },
//                           ),
//                           10.verticalSpace,
//                           MunciDropDown(
//                             munciId: pMunciId.value,
//                             enabled: true,
//                             onValue: (value) {
//                               pMunciId.value = value;
//                             },
//                           ),
//                           10.verticalSpace,
//                           CustomTextFormField(
//                             controller: pCurrentWardNo,
//                             label: l10.wardNo,
//                             needvalidate: true,
//                           ),
//                           10.verticalSpace,
//                           CustomTextFormField(
//                             controller: pStreetAddress,
//                             label: l10.streetAddress,
//                             needvalidate: false,
//                           ),
//                           10.verticalSpace,
//                           CustomTextFormField(
//                             controller: pHouseNo,
//                             label: l10.house_block_no,
//                             needvalidate: false,
//                           ),
//                           ValueListenableBuilder(
//                               valueListenable: _markTemp,
//                               builder: (context, markValue, _) {
//                                 if (markValue) {
//                                   tProvinceId.value = pProvinceId.value;
//                                   tDistrictId.value = pDistrictId.value;
//                                   tmunciId.value = pMunciId.value;
//                                   tCurrentWardNo = tCurrentWardNo;
//                                   tStreetAddress = pStreetAddress;
//                                   tHouseNo = pHouseNo;
//                                 } else if (!markValue) {
//                                   tProvinceId.value = 0;
//                                   tDistrictId.value = 0;
//                                   tmunciId.value = 0;
//                                   tCurrentWardNo.text =
//                                       "${widget.model.profileDataModel.newTempWardNo ?? ""}";
//                                   tStreetAddress.text = "";
//                                   tHouseNo.text = "";
//                                 }
//                                 return Visibility(
//                                     visible: showtTemp,
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         10.verticalSpace,
//                                         Row(
//                                           children: [
//                                             Text(
//                                               l10.tempAddress,
//                                               style: Theme.of(context)
//                                                   .textTheme
//                                                   .titleLarge,
//                                             ),
//                                             Spacer(),
//                                             Expanded(
//                                               flex: 2,
//                                               child: CheckboxListTile(
//                                                 enabled:
//                                                     markValue ? false : true,
//                                                 activeColor:
//                                                     AppColors.primaryColor,
//                                                 value: markValue,
//                                                 onChanged: (value) {
//                                                   _markTemp.value =
//                                                       !_markTemp.value;
//                                                 },
//                                                 title: Text(
//                                                   "Mark as Permanant",
//                                                   style: Theme.of(context)
//                                                       .textTheme
//                                                       .bodyMedium!
//                                                       .copyWith(
//                                                         color: AppColors
//                                                             .blackColor,
//                                                       ),
//                                                 ),
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                         Text(
//                                           l10.sabik_address,
//                                           style: Theme.of(context)
//                                               .textTheme
//                                               .titleSmall,
//                                         ),
//                                         ZoneDropdown(
//                                             zoneId: stZonalId.value,
//                                             onValue: (val) {
//                                               stZonalId.value = val;
//                                             }),
//                                         OldDistrictDropdown(
//                                           districtId: stDistrictId.value,
//                                           onValue: (val) {
//                                             stDistrictId.value = val;
//                                           },
//                                         ),
//                                         OldLocalBodyDropdown(
//                                           localBodyId: stmunciId.value,
//                                           onValue: (val) {
//                                             stmunciId.value = val;
//                                           },
//                                         ),
//                                         10.verticalSpace,
//                                         CustomTextFormField(
//                                           controller: tSabikWardNo,
//                                           label: l10.wardNo,
//                                           needvalidate:
//                                               widget.model.isAddRelative
//                                                   ? false
//                                                   : showtTemp,
//                                         ),
//                                         20.h.verticalSpace,
//                                         Text(
//                                           l10.currentAddress,
//                                           style: Theme.of(context)
//                                               .textTheme
//                                               .titleSmall,
//                                         ),
//                                         5.h.verticalSpace,
//                                         ProvinceDropDown(
//                                           provinceId: tProvinceId.value,
//                                           onValue: (value) {
//                                             tProvinceId.value = value;
//                                           },
//                                         ),
//                                         10.verticalSpace,
//                                         DistrictDropDown(
//                                           districtId: tDistrictId.value,
//                                           enabled: true,
//                                           onValue: (value) {
//                                             tDistrictId.value = value;
//                                           },
//                                         ),
//                                         10.verticalSpace,
//                                         MunciDropDown(
//                                             validate: widget.model.isAddRelative
//                                                 ? false
//                                                 : true,
//                                             munciId: tmunciId.value,
//                                             enabled: true,
//                                             onValue: (value) {
//                                               tmunciId.value = value;
//                                             }),
//                                         10.verticalSpace,
//                                         CustomTextFormField(
//                                           controller: tCurrentWardNo,
//                                           label: l10.wardNo,
//                                           needvalidate:
//                                               widget.model.isAddRelative
//                                                   ? false
//                                                   : showtTemp,
//                                         ),
//                                         10.verticalSpace,
//                                         CustomTextFormField(
//                                           controller: tStreetAddress,
//                                           label: l10.streetAddress,
//                                           needvalidate: false,
//                                         ),
//                                         10.verticalSpace,
//                                         CustomTextFormField(
//                                           controller: tHouseNo,
//                                           label: l10.house_block_no,
//                                           needvalidate: false,
//                                           keyboardType: TextInputType.number,
//                                         ),
//                                       ],
//                                     ));
//                               }),
//                           30.verticalSpace,
//                           CustomButton(
//                               btnTitle: l10.proceed_btn,
//                               onPressed: () {
//                                 if (_formKey.currentState!.validate()) {
//                                   SifarishLinkPostModel setModel =
//                                       SifarishLinkPostModel(
//                                     clientId: int.parse(AppConstants.CLIENT_ID),
//                                     firstNameEn: firstName.text.trim(),
//                                     middleNameEn: middleName.text.trim(),
//                                     lastNameEn: lastName.text.trim(),
//                                     firstNameNp: firstNameNp.text.trim(),
//                                     middleNameNp: middleNameNp.text.trim(),
//                                     lastNameNp: lastNameNp.text.trim(),
//                                     gender: _selectedGender.value,
//                                     mobileNum: phone.text.trim(),
//                                     email: email.text.trim(),
//                                     dobBs: dobInBs.text.trim(),
//                                     dobAd: dobInAD.text.trim(),
//                                     relationId: _selectedrelation.value.id,
//                                     birthLocation: birthPlace.text.trim(),
//                                     isDeath: _isDeathStatus.value,
//                                     dodInBs: deathDate.text.trim(),
//                                     // perement address
//                                     permanentprovinceId: pProvinceId.value,
//                                     permanentDistrictId: pDistrictId.value,
//                                     permanentVdcMunId: pMunciId.value,
//                                     permanentWardNo: pCurrentWardNo.text.trim(),
//                                     permanentStreetName:
//                                         pStreetAddress.text.trim(),
//                                     permanentHouseNo: pHouseNo.text.trim(),
//                                     sabikPermanentWardNo:
//                                         pSabikWardNo.text.trim(),
//                                     // temp address
//                                     tempprovinceId: tProvinceId.value,
//                                     tempDistrictId: tDistrictId.value,
//                                     tempVdcMunId: tmunciId.value,
//                                     tempWardNo: tCurrentWardNo.text.trim(),
//                                     tempHouseNo: tHouseNo.text.trim(),
//                                     tempStreetName: tStreetAddress.text.trim(),
//                                     sabikPermanentZonalId: spZonalId.value,
//                                     sabikPermanentDistrictId:
//                                         spDistrictId.value,
//                                     sabikPermanentMunId: spMunciId.value,
//                                     sabikTempWardNo: tSabikWardNo.text.trim(),
//                                     sabikTempZonalId: stZonalId.value,
//                                     sabikTempDistrictId: stDistrictId.value,
//                                     sabikTempVdcMunId: stmunciId.value,
//                                   );
//                                   if (widget.model.isPersonal) {
//                                     context.read<ProfileBloc>().add(
//                                         UpdateprofileInfoEvent(
//                                             updateModel: setModel));
//                                   } else if (widget.model.isRelative) {
//                                     context.read<RelativeInformationBloc>().add(
//                                         UpdateRelativeInfoEvent(
//                                             relativeInfoModel: setModel));
//                                   } else if (widget.model.isAddRelative) {
//                                     context.read<RelativeInformationBloc>().add(
//                                         AddRelativeInfoEvent(
//                                             relativeInfoModel: setModel));
//                                   }
//                                 }
//                               }),
//                           30.verticalSpace
//                         ],
//                       );
//                     }),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
