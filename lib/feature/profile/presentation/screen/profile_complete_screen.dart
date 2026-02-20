import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_cam_gallery_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_login_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifaris_documents_modul.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifarish_form_module.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/custom_date_field.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/custom_file_uploader_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/sthaniya_full_address_form.dart';
import 'package:gas_flutter/feature/profile/domain/dao/kyc_model.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_state.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';

class CompleteProfileScreen extends StatefulWidget {
  final bool isFromCompleteProfile;
  const CompleteProfileScreen({super.key, this.isFromCompleteProfile = false});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _page = PageController();
  int _index = 0;

  bool _isEditing = false; // NEW

  // ... your existing controllers ...

  @override
  void initState() {
    if (widget.isFromCompleteProfile) {
      _isEditing = true;
    }
    super.initState();
    loadData();
  }

  void loadData() {
    print('Loading data for CompleteProfileScreen');
    final dao = getIt<MyProfileCubit>().state.kycProfileState.data;
    print('Loaded KYC DAO: ${dao?.toJson()}');
    _fillControllersFromDao(dao ??
        KycRequest(
          fullnameEn: dao?.fullnameEn,
          fullnameNp: dao?.fullnameNp,
          mobiles: dao?.mobiles,
          relatives: dao?.relatives,
          birthLocation: dao?.birthLocation,
          clientWard: dao?.clientWard,
          citizenshipIssuedDateAd: dao?.citizenshipIssuedDateAd,
          citizenshipIssuedDateBs: dao?.citizenshipIssuedDateBs,
          citizenshipIssuedDistrictId: dao?.citizenshipIssuedDistrictId,
          email: dao?.email,
          citizenshipNumber: dao?.citizenshipNumber,
          dobAd: dao?.dobAd,
          dobBs: dao?.dobBs,
          genderId: dao?.genderId,
          citizenshipFront: dao?.citizenshipFront,
          citizenshipBack: dao?.citizenshipBack,
          newPermanentProvinceId: dao?.newPermanentProvinceId,
          newPermanentDistrictId: dao?.newPermanentDistrictId,
          newPermanentVdcMunId: dao?.newPermanentVdcMunId,
          newPermanentWardNo: dao?.newPermanentWardNo,
          newTempProvinceId: dao?.newTempProvinceId,
          newTempDistrictId: dao?.newTempDistrictId,
          newTempVdcMunId: dao?.newTempVdcMunId,
          newTempWardNo: dao?.newTempWardNo,
          nationalIdcardNo: dao?.nationalIdcardNo,
          phones: dao?.phones,
          nationalityId: dao?.nationalityId,
          tempDistrictId: dao?.tempDistrictId,
        ));
    setState(() {});
  }

  void _fillControllersFromDao(KycRequest? dao) {
    // personal details
    fullName.text = dao?.fullnameEn ??
        getIt<MyProfileCubit>().state.myProfileState.data?.fullname ??
        '';
    fullNameNp.text = dao?.fullnameNp ??
        getIt<MyProfileCubit>().state.myProfileState.data?.fullnameNe ??
        '';

    phone.text = dao?.mobiles ??
        getIt<MyProfileCubit>().state.myProfileState.data?.mobileNo ??
        '';

    email.text = dao?.email ??
        getIt<MyProfileCubit>().state.myProfileState.data?.email ??
        '';
    // genderId.text = (dao?.genderId != null)
    //     ? dao?.genderId.toString() ?? ""
    //     : getIt<MyProfileCubit>().state.myProfileState.data?.genderId != null
    genderId.text = (dao?.genderId != null ? dao?.genderId.toString() : '') ??
        ((getIt<MyProfileCubit>().state.myProfileState.data?.genderId != null
            ? getIt<MyProfileCubit>()
                    .state
                    .myProfileState
                    .data
                    ?.genderId
                    .toString() ??
                ''
            : ''));

    nationalIdNo.text = dao?.nationalIdcardNo ?? '';
    citizenshipNo.text = dao?.citizenshipNumber ?? '';
    citizenIssuedDate = dao?.citizenshipIssuedDateBs != null &&
            dao!.citizenshipIssuedDateBs!.isNotEmpty
        ? DateTime.tryParse(dao.citizenshipIssuedDateBs!) ?? DateTime.now()
        : DateTime.now();

    ciitzenshipIssueDate.text =
        citizenIssuedDate.toIso8601String().split('T').firstOrNull ?? '';
    // citizenIssuedDistrict.text = dao?.citizenshipIssuedDistrictId ?? '';
    citizenIssuedDistrict.text = isEnglish ?
     (dao?.citizenshipIssuedDistrictNp != null
                    ? dao?.citizenshipIssuedDistrictNp.toString()
                    : '') ??
                ''
     : (dao?.citizenshipIssuedDistrictNp != null
                    ? dao?.citizenshipIssuedDistrictNp.toString()
                    : '') ??
                '';
    // Address INfo ================================================
    permanentProvinceId.text = (dao?.newPermanentProvinceId != null
            ? dao?.newPermanentProvinceId.toString()
            : '') ??
        '';
    permanentProvinceName.text = isEnglish
        ? (dao?.newPermanentProvinceNameEn != null
                ? dao?.newPermanentProvinceNameEn.toString()
                : '') ??
            ''
        : (dao?.newPermanentProvinceNameNp != null
                ? dao?.newPermanentProvinceNameNp.toString()
                : '') ??
            '';

    permanentDistrictId.text = (dao?.newPermanentDistrictId != null
            ? dao?.newPermanentDistrictId.toString()
            : '') ??
        '';
    permanentDistrictName.text = isEnglish
        ? (dao?.newPermanentDistrictNameEn != null
                ? dao?.newPermanentDistrictNameEn.toString()
                : '') ??
            ''
        : (dao?.newPermanentDistrictNameNp != null
                ? dao?.newPermanentDistrictNameNp.toString()
                : '') ??
            '';
    permanentMunicipalityId.text = (dao?.newPermanentVdcMunId != null
            ? dao?.newPermanentVdcMunId.toString()
            : '') ??
        '';
    permanentMunicipalityName.text = isEnglish
        ? (dao?.newPermanentVdcMunNameEn != null
                ? dao?.newPermanentVdcMunNameEn.toString()
                : '') ??
            ''
        : (dao?.newPermanentVdcMunNameNp != null
                ? dao?.newPermanentVdcMunNameNp.toString()
                : '') ??
            '';
    permanentWardNo.text = (dao?.newPermanentWardNo != null
            ? dao?.newPermanentWardNo.toString()
            : '') ??
        '';
    tempProvinceId.text = (dao?.newTempProvinceId != null
            ? dao?.newTempProvinceId.toString()
            : '') ??
        '';
    tempProvinceName.text = isEnglish
        ? (dao?.tempProvinceNameEn != null
                ? dao?.tempProvinceNameEn.toString()
                : '') ??
            ''
        : (dao?.tempProvinceNameNp != null
                ? dao?.tempProvinceNameNp.toString()
                : '') ??
            '';
    tempDistrictId.text = (dao?.newTempDistrictId != null
            ? dao?.newTempDistrictId.toString()
            : '') ??
        '';
    tempDistrictName.text = isEnglish
        ? (dao?.tempDistrictNameEn != null
                ? dao?.tempDistrictNameEn.toString()
                : '') ??
            ''
        : (dao?.tempDistrictNameNp != null
                ? dao?.tempDistrictNameNp.toString()
                : '') ??
            '';
    tempMunicipalityId.text =
        (dao?.newTempVdcMunId != null ? dao?.newTempVdcMunId.toString() : '') ??
            '';
    tempMunicipalityName.text = isEnglish
        ? (dao?.tempVdcMunNameEn != null
                ? dao?.tempVdcMunNameEn.toString()
                : '') ??
            ''
        : (dao?.tempVdcMunNameNp != null
                ? dao?.tempVdcMunNameNp.toString()
                : '') ??
            '';
    tempWardNo.text =
        (dao?.newTempWardNo != null ? dao?.newTempWardNo.toString() : '') ?? '';

    // relative info ================================================

    Relatives? father = dao?.relatives?.firstWhereOrNull(
        (Relatives e) => e.relationNameEn?.toLowerCase() == 'father');

    Relatives? mother = dao?.relatives?.firstWhereOrNull(
        (Relatives e) => e.relationNameEn?.toLowerCase() == 'mother');
    Relatives? grandfather = dao?.relatives?.firstWhereOrNull(
        (Relatives e) => e.relationNameEn?.toLowerCase() == 'grand father');

    fatherNameEn.text = father?.fullnameEn ?? '';
    fatherNameNp.text = father?.fullnameNp ?? '';
    motherNameEn.text = mother?.fullnameEn ?? '';
    motherNameNp.text = mother?.fullnameNp ?? '';
    grandFatherEn.text = grandfather?.fullnameEn ?? '';
    grandFatherNp.text = grandfather?.fullnameNp ?? '';
    citizenshipNo.text = dao?.citizenshipNumber ?? '';
    // citizenIssuedDistrict.text = dao?.citizenshipIssuedDistrictId ?? '';
    citizenIssuedDate =
        DateTime.tryParse(dao?.citizenshipIssuedDateAd ?? '') ?? DateTime.now();
    // Optional: dob = dao?.dob
    // permAddr.text = dao?.permanentStreetName ?? '';
    // permCity.text = dao?.permanentDistrictId ?? '';
    // tempAddr.text = dao?.tempStreetName ?? '';
    // tempCity.text = dao?.tempCity ?? '';
    // tempZip.text = dao?.tempZip ?? '';
    citizenshipNo.text = dao?.citizenshipNumber ?? '';
    // citizenIssuedDistrict.text = dao?.citizenshipIssuedDistrictId ?? '';
    citizenIssuedDistrict.text = (dao?.citizenshipIssuedDistrictNp != null
                    ? dao?.citizenshipIssuedDistrictNp.toString()
                    : '') ??
                '';
    /// document   docFront = dao?.citizenshipFront;
    docBack = dao?.citizenshipBack;
    docFront = dao?.citizenshipFront;
  }

  // forms
  final _relativeInfoKey = GlobalKey<FormState>();
  final _personalDetailKey = GlobalKey<FormState>();

  final _addressKey = GlobalKey<FormState>();

  // personal detail ============================================
  TextEditingController fullName = TextEditingController();
  TextEditingController fullNameNp = TextEditingController();
  TextEditingController email = TextEditingController();

  TextEditingController genderId = TextEditingController();
  TextEditingController nationalIdNo = TextEditingController();
  TextEditingController ciitzenshipNo = TextEditingController();
  // citizenship
  TextEditingController citizenshipNo = TextEditingController();
  DateTime citizenIssuedDate = DateTime.now();
  TextEditingController ciitzenshipIssueDate = TextEditingController();

  TextEditingController citizenIssuedDistrict = TextEditingController();

  TextEditingController phone = TextEditingController();
  DateTime? dob;

// Address ================================================

  TextEditingController permanentProvinceId = TextEditingController();
  TextEditingController permanentProvinceName = TextEditingController();

  TextEditingController permanentDistrictId = TextEditingController();
  TextEditingController permanentDistrictName = TextEditingController();

  TextEditingController permanentMunicipalityId = TextEditingController();
  TextEditingController permanentMunicipalityName = TextEditingController();
  TextEditingController permanentWardNo = TextEditingController();

  TextEditingController tempProvinceId = TextEditingController();
  TextEditingController tempProvinceName = TextEditingController();
  TextEditingController tempDistrictId = TextEditingController();
  TextEditingController tempDistrictName = TextEditingController();
  TextEditingController tempMunicipalityId = TextEditingController();
  TextEditingController tempMunicipalityName = TextEditingController();
  TextEditingController tempWardNo = TextEditingController();

// Relative // =================================================
  TextEditingController fatherNameEn = TextEditingController();
  TextEditingController fatherNameNp = TextEditingController();

  TextEditingController motherNameNp = TextEditingController();
  TextEditingController motherNameEn = TextEditingController();

  TextEditingController grandFatherNp = TextEditingController();
  TextEditingController grandFatherEn = TextEditingController();

  bool sameAsPerm = false;

  String? docFront;
  String? docBack;

  bool submitted = false;

  @override
  void dispose() {
    _page.dispose();
    fullName.dispose();
    phone.dispose();
    fatherNameEn.dispose();
    motherNameNp.dispose();
    motherNameEn.dispose();
    grandFatherNp.dispose();
    grandFatherEn.dispose();
    phone.dispose();
    dob = null;

    super.dispose();
  }

  int get totalSteps => 5;

  double get progress => (_index + 1) / totalSteps;

  Future<void> pickDob() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null) setState(() => dob = picked);
  }

  void copyPermToTemp(bool v) {
    setState(() {
      sameAsPerm = v;
      if (v) {
        tempProvinceId.text = permanentProvinceId.text;
        tempProvinceName.text = permanentProvinceName.text;
        tempDistrictId.text = permanentDistrictId.text;
        tempDistrictName.text = permanentDistrictName.text;
        tempMunicipalityId.text = permanentMunicipalityId.text;
        tempMunicipalityName.text = permanentMunicipalityName.text;
        tempWardNo.text = permanentWardNo.text;
      } else {
        tempProvinceId.clear();
        tempDistrictId.clear();
        tempMunicipalityId.clear();

        tempWardNo.clear();
      }
    });
  }

  Future<void> fakePick({required bool front}) async {
    await showMediaPicker(
      context,
      isVideo: false,
    );
    String? filePath = getIt<NavigationService>()
        .getNavigationContext()
        .read<MediaStoreCubit>()
        .state
        ?.filePath;
    if (front) {
      setState(() {
        docFront = filePath;
      });
    } else {
      setState(() {
        docBack = filePath;
      });
    }

    // await Future.delayed(const Duration(milliseconds: 250));
    // setState(() {
    //   if (front) {
    //     docFront = '/path/citizenship_front.jpg';
    //   } else {
    //     docBack = '/path/citizenship_back.jpg';
    //   }
    // });
  }

  bool validateStep(int i) {
    if (i == 0) {
      final ok = _personalDetailKey.currentState?.validate() ?? false;
      return ok;
    }
    if (i == 1) {
      return _addressKey.currentState?.validate() ?? false;
    }
    if (i == 2) {
      final ok = _relativeInfoKey.currentState?.validate() ?? false;
      return ok;
    }

    if (i == 3) {
      return docFront != null && docBack != null;
    }
    return true;
  }

  Future<void> next() async {
    setState(() => submitted = true);
    if (!validateStep(_index)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: TextWidget(
            'Please complete required fields',
            color: AppColors.whiteColor,
          ),
          backgroundColor: AppColors.errorColor.lightModeColor,
        ),
      );
      return;
    }

    if (_index < totalSteps - 1) {
      setState(() => _index += 1);
      await _page.animateToPage(
        _index,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      final model = KycRequest(
        fullnameEn: fullName.text,
        fullnameNp: fullNameNp.text,
        mobiles: phone.text,
        relatives: [
          Relatives(
            relationNameEn: 'father',
            fullnameEn: fatherNameEn.text,
            relationNameNp: 'बुबा',
            fullnameNp: fatherNameNp.text,
            keyEn: 'father_name_en',
            keyNp: 'father_name_np',
          ),
          Relatives(
            relationNameEn: 'mother',
            fullnameEn: motherNameEn.text,
            relationNameNp: 'आमा',
            fullnameNp: motherNameNp.text,
            keyEn: 'mother_name_en',
            keyNp: 'mother_name_np',
          ),
          Relatives(
            relationNameEn: 'grandfather',
            fullnameEn: grandFatherEn.text,
            relationNameNp: 'हजुरबा',
            keyEn: 'grandfather_name_en',
            keyNp: 'grandfather_name_np',
            fullnameNp: grandFatherNp.text,
          ),
        ],
        birthLocation: '',
        clientWard:
            getIt<MyProfileCubit>().state.myProfileState.data?.wardNo ?? '',
        citizenshipIssuedDateAd:
            citizenIssuedDate.toIso8601String().split('T').firstOrNull ?? '',
        citizenshipIssuedDateBs:
            citizenIssuedDate.toIso8601String().split('T').firstOrNull ?? '',
        citizenshipIssuedDistrictId: citizenIssuedDistrict.text,

        email: email.text.isNotEmpty
            ? email.text
            : getIt<MyProfileCubit>().state.myProfileState.data?.email ?? '',
        genderId: genderId.text.isNotEmpty
            ? genderId.text
            : getIt<MyProfileCubit>().state.myProfileState.data?.genderId,
        citizenshipBack: docFront,
        citizenshipFront: docBack,
        citizenshipNumber: citizenshipNo.text,
        newPermanentProvinceId: permanentProvinceId.text,
        newPermanentDistrictId: permanentDistrictId.text,
        newPermanentVdcMunId: permanentMunicipalityId.text,
        newPermanentWardNo: permanentWardNo.text,
        newTempProvinceId: tempProvinceId.text,
        newTempDistrictId: tempDistrictId.text,
        newTempVdcMunId: tempMunicipalityId.text,
        newTempWardNo: tempWardNo.text,
        nationalIdcardNo: nationalIdNo.text,
        phones: phone.text,

        // fullName: fullName.text,
        // fullNameNp: fullNameNp.text,
        // fatherNameEn: fatherNameEn.text,
        // fatherNameNp: fatherNameNp.text,
        // motherNameEn: motherNameEn.text,
        // motherNameNp: motherNameNp.text,
        // grandFatherEn: grandFatherEn.text,
        // grandFatherNp: grandFatherNp.text,
        // phone: phone.text,
        // permAddr: permAddr.text,
        // permCity: permCity.text,
        // permZip: permZip.text,
        // tempAddr: tempAddr.text,
        // tempCity: tempCity.text,
        // tempZip: tempZip.text,
        // citizenshipNo: citizenshipNo.text,
        // citizenIssuedDate:
        //     citizenIssuedDate.toIso8601String().split('T').firstOrNull ?? '',
        // citizenIssuedDistrict: citizenIssuedDistrict.text,
        // docFrontPath: docFront!, // local path string
        // docBackPath: docBack!, // local path string
      );

      getIt<MyProfileCubit>().submitKycProfile(
        model,
      );
    }
  }

  Future<void> back() async {
    if (_index == 0) return;
    setState(() => _index -= 1);
    await _page.animateToPage(
      _index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.of(context).viewInsets.bottom;
    return BlocConsumer<MyProfileCubit, MyProfileState>(
      listenWhen: (prev, curr) =>
          prev.kycState.absNormalStatus != curr.kycState.absNormalStatus,
      listener: (context, state) {
        if (state.kycState.absNormalStatus == AbsNormalStatus.success) {
          // reload latest profile into controllers
          _fillControllersFromDao(state.kycState.data);
          setState(() {
            _isEditing = false;
            _index = 0;
          });
        }
      },
      builder: (context, state) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            title: TextWidget(
              widget.isFromCompleteProfile
                  ? 'KYC Profile'
                  : _isEditing
                      ? 'Edit profile'
                      : 'Your profile',
              textType: TextTypeConstants.custom,
              textOptions: TextOptions(
                fontSize: 19.sp,
              ),
            ),
            actions: [
              if (!_isEditing)
                BlocBuilder<MyProfileCubit, MyProfileState>(
                  builder: (context, state) {
                    return IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        // _fillControllersFromDao(state.kycState.data);
                        setState(() => _isEditing = true);
                      },
                      tooltip: 'Edit',
                    ).visible(
                        !(state.myProfileState.data?.hasKycVerified ?? false));
                  },
                )
              else
                TextButton(
                  onPressed: () {
                    if (widget.isFromCompleteProfile) {
                      getIt<NavigationService>().pop();
                      return;
                    }
                    setState(() {
                      _isEditing = false;
                      _index = 0;
                      _page.jumpToPage(0);
                    });
                  },
                  child: const Text('Cancel'),
                ),
            ],
            bottom: _isEditing
                ? PreferredSize(
                    preferredSize: const Size.fromHeight(6),
                    child: LinearProgressIndicator(
                      value: progress,
                      color: AppColors.primaryColor.lightModeColor,
                      backgroundColor: AppColors.primaryColor.lightModeColor
                          .withValues(alpha: 0.2),
                    ),
                  )
                : null,
          ),
          bottomNavigationBar: !_isEditing
              ? null
              : SafeArea(
                  // top: false,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                        16, 12, 16, 12 + (insets > 0 ? insets : 0)),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      border: Border(
                          top: BorderSide(
                              color: Theme.of(context).dividerColor)),
                    ),
                    child: Row(
                      children: [
                        OutlinedButton.icon(
                          onPressed: _index == 0 ? null : back,
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Back'),
                        ),
                        const Spacer(),
                        BlocBuilder<MyProfileCubit, MyProfileState>(
                          builder: (context, state) {
                            return state.kycState.absNormalStatus ==
                                    AbsNormalStatus.loading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator.adaptive(),
                                  )
                                : FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor:
                                          AppColors.primaryColor.lightModeColor,
                                      foregroundColor:
                                          AppColors.whiteColor.lightModeColor,
                                      iconColor:
                                          AppColors.whiteColor.lightModeColor,
                                    ),
                                    onPressed: next,
                                    icon: Icon(_index == totalSteps - 1
                                        ? Icons.check
                                        : Icons.arrow_forward),
                                    label: Text(_index == totalSteps - 1
                                        ? 'Submit'
                                        : 'Next'),
                                  );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: IndexedStack(
                  index: _isEditing ? 1 : 0,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    // 0) READ-ONLY VIEW
                    ProfileSummaryView(
                      newPermanentProvinceName: permanentProvinceName.text,
                      newPermanentDistrictName: permanentDistrictName.text,
                      newPermanentMunicipalityName:
                          permanentMunicipalityName.text,
                      newPermanentWardNo: permanentWardNo.text,
                      newTemporaryProvinceName: tempProvinceName.text,
                      email: email.text,
                      genderId: genderId.text,
                      nationalIdNo: nationalIdNo.text,
                      newTemporaryDistrictName: tempDistrictName.text,
                      newTemporaryMunicipalityName: tempMunicipalityName.text,
                      newTemporaryWardNo: tempWardNo.text,
                      citizenIssueDateBS: citizenIssuedDate
                          .toIso8601String()
                          .split('T')
                          .firstOrNull,
                      citizenIssueDistrict: citizenIssuedDistrict.text,
                      citizenIssueDistrictId: citizenIssuedDistrict.text,
                      fullNameEn: fullName.text,
                      fullNameNp: fullNameNp.text,
                      fatherNameEn: fatherNameEn.text,
                      fatherNameNp: fatherNameNp.text,
                      motherNameEn: motherNameEn.text,
                      motherNameNp: motherNameNp.text,
                      grandFatherEn: grandFatherEn.text,
                      grandFatherNp: grandFatherNp.text,
                      phone: phone.text,
                      citizenIssueDate: citizenIssuedDate
                          .toIso8601String()
                          .split('T')
                          .firstOrNull,
                      citizenshipNo: citizenshipNo.text,
                      front: docFront,
                      back: docBack,
                      issuedDate: citizenIssuedDate,
                      issuedDistrict: citizenIssuedDistrict.text,
                      dob: '',
                    ),
                    Column(
                      children: [
                        _WizardHeader(index: _index),
                        Divider(
                          height: 0.1,
                          thickness: 0.1,
                          color: AppColors.greyColor.lightModeColor,
                        ),
                        Expanded(
                          child: PageView(
                            controller: _page,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              _PersonalDetailStep(
                                formKey: _personalDetailKey,
                                fullNameEn: fullName,
                                citizenIssueDate: ciitzenshipIssueDate,
                                fullNameNp: fullNameNp,
                                citizenIssueDistrictId: citizenIssuedDistrict,
                                citizenshipNo: citizenshipNo,
                                email: email,
                                genderId: genderId,
                                mobileNo: phone,
                                nationalIdNo: nationalIdNo,
                                onPickcitizenIssueDate: pickDob,
                              ),
                              _AddressStep(
                                permanentDistrictName: permanentDistrictName,
                                permanentMunicipalityName:
                                    permanentMunicipalityName,
                                permanentProvinceName: permanentProvinceName,
                                tempDistrictName: tempDistrictName,
                                tempMunicipalityName: tempMunicipalityName,
                                tempProvinceName: tempProvinceName,
                                formKey: _addressKey,
                                permanentProvinceId: permanentProvinceId,
                                permanentDistrictId: permanentDistrictId,
                                permanentMunicipalityId:
                                    permanentMunicipalityId,
                                permanentWardNo: permanentWardNo,
                                tempProvinceId: tempProvinceId,
                                tempDistrictId: tempDistrictId,
                                tempMunicipalityId: tempMunicipalityId,
                                tempWardNo: tempWardNo,
                                sameAsPerm: sameAsPerm,
                                onToggleSame: copyPermToTemp,
                                submitted: submitted,
                              ),
                              _RelativeInfoStep(
                                formKey: _relativeInfoKey,
                                phone: phone,
                                fatherNameEn: fatherNameEn,
                                fatherNameNp: fatherNameNp,
                                motherNameEn: motherNameEn,
                                motherNameNp: motherNameNp,
                                grandFatherEn: grandFatherEn,
                                grandFatherNp: grandFatherNp,
                                dob: dob,
                                onPickDob: pickDob,
                                submitted: submitted,
                              ),
                              _DocsStep(
                                front: docFront,
                                back: docBack,
                                pickFront: (val) {
                                  docFront = val;
                                  setState(() {});
                                },
                                pickBack: (val) {
                                  docBack = val;
                                  setState(() {});
                                },
                                submitted: submitted,
                              ),
                              _ReviewStep(
                                citizenshipIssuedDateBS: citizenIssuedDate
                                        .toIso8601String()
                                        .split('T')
                                        .firstOrNull ??
                                    '',
                                citizenshipNo: citizenshipNo.text,
                                citizenshipIssuedDistrict:
                                    citizenIssuedDistrict.text,
                                fullNameNp: fullNameNp.text,
                                fatherNameEn: fatherNameEn.text,
                                newPermanentDistrictName:
                                    permanentDistrictName.text,
                                newPermanentMunicipalityName:
                                    permanentMunicipalityName.text,
                                newPermanentProvinceName:
                                    permanentProvinceName.text,
                                newPermanentWardNo: permanentWardNo.text,
                                newTemporaryDistrictName: tempDistrictName.text,
                                newTemporaryMunicipalityName:
                                    tempMunicipalityName.text,
                                newTemporaryProvinceName: tempProvinceName.text,
                                newTemporaryWardNo: tempWardNo.text,
                                genderId: genderId.text,
                                nationalIdNo: nationalIdNo.text,
                                fatherNameNp: fatherNameNp.text,
                                motherNameEn: motherNameEn.text,
                                motherNameNp: motherNameNp.text,
                                grandFatherEn: grandFatherEn.text,
                                grandFatherNp: grandFatherNp.text,
                                fullName: fullName.text,
                                phone: phone.text,
                                dob: dob,
                                perm: '',
                                temp: '',
                                front: docFront,
                                back: docBack,
                                email: email.text,
                                citizenIssueDate: ciitzenshipIssueDate.text,
                                citizenIssueDistrict:
                                    citizenIssuedDistrict.text,
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _WizardHeader extends StatelessWidget {
  final int index;
  const _WizardHeader({required this.index, super.key});

  static const _labels = [
    'व्यक्तिगत विवरण',
    'ठेगना विवरण ',
    'नातेदारको विवरण ',
    'कागजात विवरण ',
    'पेश गर्नुहोस्'
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Row(
        children: List.generate(_labels.length, (i) {
          final active = i <= index;
          return Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active
                        ? AppColors.primaryColor.lightModeColor
                        : AppColors.lightGreyColor.lightModeColor,
                  ),
                  child: Icon(
                    i == 0
                        ? Icons.person
                        : i == 1
                            ? Icons.home_work
                            : i == 2
                                ? Icons.family_restroom
                                : i == 3
                                    ? Icons.edit_document
                                    : Icons.check_circle,
                    size: 20,
                    color: active
                        ? AppColors.whiteColor.lightModeColor
                        : AppColors.svgIconColor.lightModeColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _labels[i],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelMedium,
                  // maxLines: 1,
                  // overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _RelativeInfoStep extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  final TextEditingController fatherNameNp;
  final TextEditingController fatherNameEn;
  final TextEditingController motherNameNp;
  final TextEditingController motherNameEn;
  final TextEditingController grandFatherNp;
  final TextEditingController grandFatherEn;

  final TextEditingController phone;
  final DateTime? dob;
  final VoidCallback onPickDob;
  final bool submitted;

  const _RelativeInfoStep({
    super.key,
    required this.formKey,
    required this.fatherNameEn,
    required this.fatherNameNp,
    required this.motherNameEn,
    required this.motherNameNp,
    required this.grandFatherEn,
    required this.grandFatherNp,
    required this.phone,
    required this.dob,
    required this.onPickDob,
    required this.submitted,
  });

  @override
  Widget build(BuildContext context) {
    return _ScrollCard(
      child: Form(
        key: formKey,
        autovalidateMode:
            submitted ? AutovalidateMode.always : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.verticalSpace,

            TextFieldWidget(
              controller: fatherNameEn,
              labelText: 'Father\'s name (English)',
              validator: FormValidator.fieldRequireValidator,
            ),
            10.verticalSpace,

            TextFieldWidget(
              controller: fatherNameNp,
              labelText: 'बाबुको नाम (नेपालीमा)',
              validator: FormValidator.fieldRequireValidator,

            ),
            10.verticalSpace,

            TextFieldWidget(
              controller: motherNameEn,
              labelText: 'Mother\'s name (English)',
              validator: FormValidator.fieldRequireValidator,

            ),
            10.verticalSpace,

            TextFieldWidget(
              controller: motherNameNp,
              labelText: 'आमाको नाम (नेपालीमा)',
              validator: FormValidator.fieldRequireValidator,

            ),
            10.verticalSpace,

            TextFieldWidget(
              controller: grandFatherEn,
              labelText: 'Grandfather\'s name (English)',
              validator: FormValidator.fieldRequireValidator,

            ),
            10.verticalSpace,

            TextFieldWidget(
              controller: grandFatherNp,
              labelText: 'हजुरबुबाको नाम (नेपालीमा)',
              validator: FormValidator.fieldRequireValidator,

            ),
            10.verticalSpace,

            // InputDecorator(
            //   decoration: InputDecoration(
            //     border: const OutlineInputBorder(gapPadding: 0),
            //     errorText: (submitted && dob == null) ? 'Required' : null,
            //   ),
            //   child: Row(
            //     children: [
            //       Expanded(
            //         child: Text(
            //           dob == null
            //               ? 'Select date'
            //               : '${dob!.year}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}',
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            // TextFieldWidget(
            //   controller: TextEditingController(
            //     text: dob == null
            //         ? ''
            //         : '${dob!.year}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}',
            //   ),
            //   labelText: 'Date of birth',
            //   hintText: 'Select date',
            //   suffixIcon: IconButton(
            //     onPressed: onPickDob,
            //     icon: const Icon(Icons.calendar_today),
            //     tooltip: 'Pick date',
            //   ),
            //   validator: FormValidator.fieldRequireValidator,
            // ),
          ],
        ),
      ),
    );
  }
}

class _PersonalDetailStep extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameEn;
  final TextEditingController fullNameNp;

  final TextEditingController mobileNo;
  final TextEditingController email;
  final TextEditingController genderId;
  final TextEditingController nationalIdNo;
  final TextEditingController citizenshipNo;

  final TextEditingController? citizenIssueDate;
  final Function() onPickcitizenIssueDate;
  final TextEditingController citizenIssueDistrictId;

  // final DateTime? dob;
  // final VoidCallback onPickDob;
  // final bool submitted;

  const _PersonalDetailStep({
    super.key,
    required this.formKey,
    required this.fullNameEn,
    required this.fullNameNp,
    this.citizenIssueDate,
    required this.citizenIssueDistrictId,
    required this.citizenshipNo,
    required this.email,
    required this.genderId,
    required this.mobileNo,
    required this.nationalIdNo,
    required this.onPickcitizenIssueDate,
  });

  @override
  Widget build(BuildContext context) {
    return _ScrollCard(
      child: Form(
        key: formKey,
        // autovalidateMode:
        //     submitted ? AutovalidateMode.always : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFieldWidget(
              controller: fullNameNp,
              labelText: 'नेपालीमा पूरा नाम',
              validator: FormValidator.fieldRequireValidator,
            ),
            10.verticalSpace,
            TextFieldWidget(
              controller: fullNameEn,
              labelText: 'Full name (English)',
              validator: FormValidator.fieldRequireValidator,
            ),
            10.verticalSpace,
            TextFieldWidget(
                controller: mobileNo,
                maxLength: 10,
                labelText: 'मोबाइल नम्बर',
                validator: FormValidator.validatePhoneNumber),
            10.verticalSpace,
            TextFieldWidget(
                controller: email,
                labelText: 'इमेल',
                validator: FormValidator.validateEmail),
            10.verticalSpace,
            // gender dropdown
            DropdownFieldWidget<String>(
              onChanged: (val) {
                genderId.text = val == 'पुरुष' ? '1' : '2';
              },
              items: ['पुरुष', 'महिला'],
              labelText: 'लिङ्ग',
              hintText: 'लिङ्ग चयन गर्नुहोस्',
              selectedItem: genderId.text.isNotEmpty
                  ? (genderId.text == '1' ? 'पुरुष' : 'महिला')
                  : null,
              itemAsString: (val) => val ?? '',
              validatorFunc: (p0) => FormValidator.fieldRequireValidator(p0),
            ),
            10.verticalSpace,
            TextFieldWidget(
              controller: nationalIdNo,
              labelText: 'राष्ट्रिय परिचयपत्र न',
              validator: FormValidator.fieldRequireValidator,
            ),
            10.verticalSpace,
            TextFieldWidget(
              controller: citizenshipNo,
              labelText: 'नागरिकता न ',
              validator: FormValidator.fieldRequireValidator,
            ),

            10.verticalSpace,
            // TextFieldWidget(
            //   controller: TextEditingController(
            //     text: citizenIssueDate == null
            //         ? ''
            //         : '${citizenIssueDate!.year}-${citizenIssueDate!.month.toString().padLeft(2, '0')}-${citizenIssueDate!.day.toString().padLeft(2, '0')}',
            //   ),
            //   labelText: 'नागरिकता जारी मिति',
            //   hintText: 'मिति चयन गर्नुहोस्',
            //   suffixIcon: IconButton(
            //     onPressed: onPickcitizenIssueDate,
            //     icon: const Icon(Icons.calendar_today),
            //     tooltip: 'मिति छान्नुहोस्',
            //   ),
            //   validator: FormValidator.fieldRequireValidator,
            // ),
            CustomDateField(
              dateController: citizenIssueDate,
              // isAutoConversion: true,
              dateFormat: 'yyyy-MM-dd',
              labelText: 'नागरिकता जारी मिति',
              validate: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressStep extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController permanentProvinceId;
  final TextEditingController permanentProvinceName;
  final TextEditingController permanentDistrictId;
  final TextEditingController permanentDistrictName;
  final TextEditingController permanentMunicipalityId;
  final TextEditingController permanentMunicipalityName;
  final TextEditingController permanentWardNo;
  final TextEditingController tempProvinceId;
  final TextEditingController tempProvinceName;
  final TextEditingController tempDistrictId;
  final TextEditingController tempDistrictName;
  final TextEditingController tempMunicipalityId;
  final TextEditingController tempMunicipalityName;
  final TextEditingController tempWardNo;
  final bool sameAsPerm;
  final ValueChanged<bool> onToggleSame;
  final bool submitted;

  const _AddressStep({
    super.key,
    required this.formKey,
    required this.permanentProvinceId,
    required this.permanentProvinceName,
    required this.permanentDistrictId,
    required this.permanentDistrictName,
    required this.permanentMunicipalityId,
    required this.permanentMunicipalityName,
    required this.permanentWardNo,
    required this.tempProvinceId,
    required this.tempProvinceName,
    required this.tempDistrictId,
    required this.tempDistrictName,
    required this.tempMunicipalityId,
    required this.tempMunicipalityName,
    required this.tempWardNo,
    required this.sameAsPerm,
    required this.onToggleSame,
    required this.submitted,
  });

  @override
  Widget build(BuildContext context) {
    return _ScrollCard(
      child: Form(
        key: formKey,
        autovalidateMode:
            submitted ? AutovalidateMode.always : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle('स्थायी ठेगाना'),

            SthaniyaNewAddressForm(
              showProvince: true,
              isForKyc: true,
              initialStateId: permanentProvinceId,
              initialDistrictName: permanentDistrictName,
              initialMunicipalityName: permanentMunicipalityName,
              initialStateName: permanentProvinceName,
              initialDistrictId: permanentDistrictId,
              initialMunicipalityId: permanentMunicipalityId,
              initialWardNo: permanentWardNo,
              initialHouseNo: TextEditingController(),
              initialStreetAddress: TextEditingController(),
              field: Fields(),
            ),
            const SizedBox(height: 8),
            const SizedBox(height: 12),
            SwitchListTile(
              trackOutlineColor: MaterialStateProperty.all(
                AppColors.primaryColor.lightModeColor,
              ),
              inactiveThumbColor: AppColors.primaryColor.lightModeColor,
              inactiveTrackColor: AppColors.primaryColor.lightModeColor,
              thumbColor: MaterialStateProperty.all(Colors.white),
              activeTrackColor:
                  AppColors.primaryColor.lightModeColor.withOpacity(0.4),
              contentPadding: EdgeInsets.zero,
              value: sameAsPerm,
              title: const TextWidget(
                'अस्थायी ठेगाना स्थायी जस्तै हो?',
                textType: TextTypeConstants.subTitle,
              ),
              onChanged: onToggleSame,
            ),

            SthaniyaNewAddressForm(
              isForKyc: true,
              initialStateId: tempProvinceId,
              initialDistrictId: tempDistrictId,
              initialMunicipalityId: tempMunicipalityId,
              initialDistrictName: permanentDistrictName,
              initialMunicipalityName: permanentMunicipalityName,
              initialStateName: permanentProvinceName,
              initialWardNo: tempWardNo,
              copySameAsPermanent: sameAsPerm,
              field: Fields(),
              showProvince: true,
            ),
            // TextFormField(
            //   controller: permanentProvinceId,
            //   decoration: const InputDecoration(labelText: 'Address'),
            //   validator: (v) =>
            //       (v == null || v.trim().isEmpty) ? 'Required' : null,
            //   onChanged: (_) {
            //     if (sameAsPerm) onToggleSame(true);
            //   },
            // ),
            // const SizedBox(height: 8),
            // Row(
            //   children: [
            //     Expanded(
            //       child: TextFormField(
            //         controller: permCity,
            //         decoration: const InputDecoration(labelText: 'City'),
            //         validator: (v) =>
            //             (v == null || v.trim().isEmpty) ? 'Required' : null,
            //         onChanged: (_) {
            //           if (sameAsPerm) onToggleSame(true);
            //         },
            //       ),
            //     ),
            //     const SizedBox(width: 8),
            //     Expanded(
            //       child: TextFormField(
            //         controller: permZip,
            //         decoration: const InputDecoration(labelText: 'ZIP'),
            //         validator: (v) =>
            //             (v == null || v.trim().isEmpty) ? 'Required' : null,
            //         onChanged: (_) {
            //           if (sameAsPerm) onToggleSame(true);
            //         },
            //       ),
            //     ),
            //   ],
            // ),

            // const _SectionTitle('अस्थायी ठेगाना'),
            // const SizedBox(height: 8),
            // TextFormField(
            //   controller: tempAddr,
            //   enabled: !sameAsPerm,
            //   decoration: const InputDecoration(labelText: 'Address'),
            //   validator: (v) =>
            //       (v == null || v.trim().isEmpty) ? 'Required' : null,
            // ),
            // const SizedBox(height: 8),
            // Row(
            //   children: [
            //     Expanded(
            //       child: TextFormField(
            //         controller: tempCity,
            //         enabled: !sameAsPerm,
            //         decoration: const InputDecoration(labelText: 'City'),
            //         validator: (v) =>
            //             (v == null || v.trim().isEmpty) ? 'Required' : null,
            //       ),
            //     ),
            //     const SizedBox(width: 8),
            //     Expanded(
            //       child: TextFormField(
            //         controller: tempZip,
            //         enabled: !sameAsPerm,
            //         decoration: const InputDecoration(labelText: 'ZIP'),
            //         validator: (v) =>
            //             (v == null || v.trim().isEmpty) ? 'Required' : null,
            //       ),
            //     ),
            // ],
            // ),
          ],
        ),
      ),
    );
  }
}

class _DocsStep extends StatefulWidget {
  final String? front;
  final String? back;

  final Function(String path) pickFront;
  final Function(String path) pickBack;
  final bool submitted;

  _DocsStep({
    super.key,
    required this.front,
    required this.back,
    required this.pickFront,
    required this.pickBack,
    required this.submitted,
  });

  @override
  State<_DocsStep> createState() => _DocsStepState();
}

class _DocsStepState extends State<_DocsStep> {
  @override
  Widget build(BuildContext context) {
    return _ScrollCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            'नागरिकता विवरण ',
          ),
          const SizedBox(height: 16),
          //
          CustomFileUploader(
            initialLocalFilePath: widget.front,
            label: 'नागरिकता अगाडि',
            onFileSelected: (val) {
              widget.pickFront(val.path);
            },
          ),

          CustomFileUploader(
            label: 'नागरिकता पछाडि',
            initialLocalFilePath: widget.back,
            onFileSelected: (val) {
              widget.pickBack(val.path);
            },
          ),
        ],
      ),
    );
  }
}

class _ReviewStep extends StatelessWidget {
  final String fullName;
  final String fullNameNp;
  final String fatherNameNp;
  final String fatherNameEn;
  final String motherNameNp;
  final String motherNameEn;
  final String grandFatherNp;
  final String grandFatherEn;
  final String citizenshipIssuedDateBS;
  final String citizenshipNo;
  final String citizenshipIssuedDistrict;

  final String phone;
  final DateTime? dob;
  final String perm;
  final String temp;
  final String? front;
  final String? back;
  final String? email;
  final String? genderId;
  final String? nationalIdNo;
  final String? citizenIssueDate;
  final String? citizenIssueDistrict;
  final String? citizenIssueDistrictId;
  final String? citizenIssueDateBS;
  final String? newPermanentProvinceName;
  final String? newPermanentDistrictName;
  final String? newPermanentMunicipalityName;
  final String? newPermanentWardNo;
  final String? newTemporaryProvinceName;
  final String? newTemporaryDistrictName;
  final String? newTemporaryMunicipalityName;
  final String? newTemporaryWardNo;

  const _ReviewStep({
    super.key,
    required this.fullName,
    required this.phone,
    required this.fullNameNp,
    required this.fatherNameNp,
    required this.fatherNameEn,
    required this.motherNameNp,
    required this.motherNameEn,
    required this.grandFatherNp,
    required this.grandFatherEn,
    required this.dob,
    required this.perm,
    required this.temp,
    required this.front,
    required this.back,
    this.email,
    this.genderId,
    this.nationalIdNo,
    this.citizenIssueDate,
    this.citizenIssueDistrict,
    this.citizenIssueDistrictId,
    this.citizenIssueDateBS,
    this.newPermanentProvinceName,
    this.newPermanentDistrictName,
    this.newPermanentMunicipalityName,
    this.newPermanentWardNo,
    this.newTemporaryProvinceName,
    this.newTemporaryDistrictName,
    this.newTemporaryMunicipalityName,
    this.newTemporaryWardNo,
    this.citizenshipIssuedDateBS = '',
    this.citizenshipNo = '',
    this.citizenshipIssuedDistrict = '',
  });

  @override
  Widget build(BuildContext context) {
    return ProfileSummaryView(
        fullNameEn: fullName,
        fullNameNp: fullNameNp,
        fatherNameEn: fatherNameEn,
        fatherNameNp: fatherNameNp,
        motherNameEn: motherNameEn,
        motherNameNp: motherNameNp,
        grandFatherEn: grandFatherEn,
        grandFatherNp: grandFatherNp,
        phone: phone,
        dob: dob.toString(),
        citizenshipNo: citizenshipNo,
        issuedDistrict: citizenshipIssuedDistrict,
        issuedDate:
            DateTime.tryParse(citizenshipIssuedDateBS) ?? DateTime.now(),
        front: front,
        back: back,
        email: email ?? '',
        genderId: genderId ?? '1',
        nationalIdNo: nationalIdNo ?? '',
        citizenIssueDate: citizenIssueDate,
        citizenIssueDistrict: citizenIssueDistrict,
        citizenIssueDistrictId: citizenIssueDistrictId,
        citizenIssueDateBS: citizenIssueDateBS,
        newPermanentProvinceName: newPermanentProvinceName ?? '',
        newPermanentDistrictName: newPermanentDistrictName ?? '',
        newPermanentMunicipalityName: newPermanentMunicipalityName ?? '',
        newPermanentWardNo: newPermanentWardNo ?? '',
        newTemporaryProvinceName: newTemporaryProvinceName ?? '',
        newTemporaryDistrictName: newTemporaryDistrictName ?? '',
        newTemporaryMunicipalityName: newTemporaryMunicipalityName ?? '',
        newTemporaryWardNo: newTemporaryWardNo ?? '');
  }
}

class _ScrollCard extends StatelessWidget {
  final Widget child;
  const _ScrollCard({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return TextWidget(
      text,
      textType: TextTypeConstants.custom,
      textOptions: TextOptions(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _DocTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _DocTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(color: cs.outlineVariant),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: cs.surfaceVariant,
              child: Icon(icon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.upload),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  final String label;
  final String value;
  final Widget? widget;
  const _ReviewRow(this.label, this.value, {super.key, this.widget});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: SizedBox(
              width: 170,
              child: Text(
                label,
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          ),
          const SizedBox(width: 8),
          if (widget != null) ...{
            widget!
          } else ...{
            Expanded(
              flex: 1,
              child: Text(
                value.isEmpty ? '-' : value,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          }
        ],
      ),
    );
  }
}

class ProfileSummaryView extends StatelessWidget {
  final String? citizenIssueDistrictId;
  final String? dob;
  final String? citizenIssueDateBS;
  final String issuedDistrict;
  final DateTime? issuedDate;

  // personal detail fields
  final String fullNameEn;
  final String fullNameNp;
  final String phone;
  final String email;
  final String genderId;
  final String nationalIdNo;
  final String? citizenIssueDate;
  final String? citizenshipNo;
  final String? citizenIssueDistrict;

  // address fields
  final String newPermanentProvinceName;
  final String newPermanentDistrictName;
  final String newPermanentMunicipalityName;
  final String newPermanentWardNo;
  final String newTemporaryProvinceName;
  final String newTemporaryDistrictName;
  final String newTemporaryMunicipalityName;
  final String newTemporaryWardNo;

  //relative fields
  final String fatherNameEn;
  final String fatherNameNp;
  final String motherNameEn;
  final String motherNameNp;
  final String grandFatherEn;
  final String grandFatherNp;

  // documents
  final String? front;
  final String? back;

  const ProfileSummaryView({
    super.key,
    required this.fullNameEn,
    required this.fullNameNp,
    required this.fatherNameEn,
    required this.fatherNameNp,
    required this.motherNameEn,
    required this.motherNameNp,
    required this.grandFatherEn,
    required this.grandFatherNp,
    required this.phone,
    required this.dob,
    required this.citizenshipNo,
    required this.issuedDistrict,
    required this.issuedDate,
    required this.front,
    required this.back,
    required this.email,
    required this.genderId,
    required this.nationalIdNo,
    required this.citizenIssueDate,
    required this.citizenIssueDistrict,
    required this.citizenIssueDistrictId,
    required this.citizenIssueDateBS,
    required this.newPermanentProvinceName,
    required this.newPermanentDistrictName,
    required this.newPermanentMunicipalityName,
    required this.newPermanentWardNo,
    required this.newTemporaryProvinceName,
    required this.newTemporaryDistrictName,
    required this.newTemporaryMunicipalityName,
    required this.newTemporaryWardNo,
  });

  Widget _buildRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: KeyValuePairWidget(
        label: label,
        value: value ?? 'N/A',
        // children: [
        //   Expanded(
        //     flex: 2,
        //     child: Text(label,
        //         style: const TextStyle(color: Colors.black54, fontSize: 14)),
        //   ),
        //   Expanded(
        //     flex: 3,
        //     child: Text(
        //       (value == null || value.isEmpty) ? 'Not provided' : value,
        //       style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        //     ),
        //   ),
        // ],
      ),
    );
  }

  Widget _buildSection(String title, dynamic icon, List<Widget> children) {
    return ShadowBorderContainer(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                icon is IconData
                    ? Icon(
                        icon,
                        size: 22.sp,
                        color: AppColors.primaryColor.lightModeColor,
                      )
                    : HugeIcon(
                        icon: icon,
                        size: 22.sp,
                        color: AppColors.primaryColor.lightModeColor,
                      ),
                const SizedBox(width: 8),
                TextWidget(
                  title,
                  textType: TextTypeConstants.title,
                ),
              ],
            ),
            Divider(
              height: 25.h,
              thickness: 0.5,
              color: AppColors.greyColor.lightModeColor,
            ),
            ...children,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSection("व्यक्तिगत जानकारी", Icons.person, [
          _buildRow("पूरा नाम (अंग्रेजी))", fullNameEn),
          _buildRow("पूरा नाम (नेपाली)", fullNameNp),
          _buildRow("मोबाइल", phone),
          _buildRow(
            "इमेल",
            email,
          ),
          _buildRow(
            "लिङ्ग",
            genderId == '1'
                ? 'पुरुष'
                : genderId == '2'
                    ? 'महिला'
                    : 'अन्य',
          ),
          _buildRow(
            "राष्ट्रिय परिचयपत्र न ",
            nationalIdNo,
          ),
          _buildRow(
            "नागरिकता न",
            citizenshipNo,
          ),
          _buildRow(
            "नागरिकता जारी मिति ",
            citizenIssueDate,
          ),
          _buildRow(
            "नागरिकता जारी जिल्ला",
            citizenIssueDistrict,
          ),
        ]),
        _buildSection("ठेगना विवरण ", HugeIcons.strokeRoundedAddressBook, [
          TextWidget('स्थायी ठेगना ', textType: TextTypeConstants.title),
          _buildRow("प्रदेश", newPermanentProvinceName),
          _buildRow("जिल्ला", newPermanentDistrictName),
          _buildRow("नगरपालिका", newPermanentMunicipalityName),
          _buildRow("वडा नं", newPermanentWardNo),
          10.verticalSpace,
          TextWidget('अस्थायी ठेगना', textType: TextTypeConstants.title),
          _buildRow("प्रदेश", newTemporaryProvinceName),
          _buildRow("जिल्ला", newTemporaryDistrictName),
          _buildRow("नगरपालिका", newTemporaryMunicipalityName),
          _buildRow("वडा नं", newTemporaryWardNo),
        ]),
        _buildSection("पारिवारिक जानकारी", Icons.family_restroom, [
          _buildRow("बुबाको नाम (नेपाली)", fatherNameNp),
          _buildRow("बुबाको नाम (अंग्रेजी)", fatherNameEn),
          _buildRow("आमाको नाम (नेपाली)", motherNameNp),
          _buildRow("आमाको नाम (अंग्रेजी)", motherNameEn),
          _buildRow("हजुरबुबाको नाम (नेपाली)", grandFatherNp),
          _buildRow("हजुरबुबाको नाम (अंग्रेजी)", grandFatherEn),
        ]),
        _buildSection(
            "कागजात विवरण", HugeIcons.strokeRoundedDocumentAttachment, [
          TextWidget('नागरिकता विवरण ', textType: TextTypeConstants.subTitle),
          if (front != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: ImageRendererWidget(
                url: front,
                height: 180.h,
                width: double.infinity,
              ),
            ),
          if (back != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: ImageRendererWidget(
                url: back,
                height: 180.h,
                width: double.infinity,
              ),
            ),
        ]),
      ],
    );
  }
}
