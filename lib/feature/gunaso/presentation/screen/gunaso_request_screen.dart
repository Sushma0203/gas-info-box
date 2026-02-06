import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_cam_gallery_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/media_preview_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/mixin/media/media_mixin.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_list_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/full_address_placemark_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/emegency_alert_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alert_request_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/widget/mobile_number_input_dialog.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_detail_dao.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_type_dao.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_request_dto.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_request_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_types_list_cubit.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_ward_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class GunanoRequestScreenArg {
  final EmergencyDao? emergencyDao;
  // for updating gunaso request
  final GunasoDetailDao? gunasoDetailDao;

  GunanoRequestScreenArg({
    this.emergencyDao,
    this.gunasoDetailDao,
  });
}

class GunasoRequestScreen extends StatefulWidget {
  final GunanoRequestScreenArg arg;

  const GunasoRequestScreen({super.key, required this.arg});
  @override
  _GunasoRequestScreenState createState() => _GunasoRequestScreenState();
}

class _GunasoRequestScreenState extends State<GunasoRequestScreen>
    with MediaMixin {
  Position? _currentPosition;
  LatLng? _currentLatLng;
  File? _currentFile;
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _wardNoController = TextEditingController();

  final TextEditingController _titleController = TextEditingController();
  final ValueNotifier<bool> _hideMobileNum = ValueNotifier<bool>(false);

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  ValueNotifier<AddressModelGeoCoding?> addressNotifier =
      ValueNotifier<AddressModelGeoCoding?>(null);

  ValueNotifier<GunasoTypeDao?> _selectedGunasoType =
      ValueNotifier<GunasoTypeDao?>(null);
  ValueNotifier<DeparmentModel?> _selectDepartment =
      ValueNotifier<DeparmentModel?>(null);
  String _selectedOption = 'ward';

  @override
  void initState() {
    initialFetching();
    _mobileController.text =
        getIt<MyProfileCubit>().state.myProfileState.data?.mobileNo ?? '';
    super.initState();
  }

  void initialFetching() {
    if (getIt<GunasoTypesListCubit>().state.data?.isEmpty ?? true) {
      getIt<GunasoTypesListCubit>().fetchGunasoTypeList(isToRefresh: true);
    }
    getIt<DeparmentListCubit>().fetchDeparments(
      isToRefresh: true,
      isToLoadall: true,
    );

    context.read<DoitWardCubit>().fetchWardList(isToRefresh: true);
    loadInitialValues();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void loadInitialValues() {
    _titleController.text = widget.arg.gunasoDetailDao?.fullName ?? '';

    _descriptionController.text = widget.arg.gunasoDetailDao?.description ?? '';
    _mobileController.text = widget.arg.gunasoDetailDao?.mobileNo ?? '';
  }

  void _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever) {
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    fetchAddress(position);

    setState(() {
      _currentPosition = position;
      _currentLatLng = LatLng(position.latitude, position.longitude);
    });
  }

  void fetchAddress(Position position) async {
    final address =
        await getAddressFromLatLng(position.latitude, position.longitude);
    addressNotifier.value = address;
  }

  Future<AddressModelGeoCoding?> getAddressFromLatLng(
      double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return AddressModelGeoCoding(
          street: place.street ?? '',
          subLocality: place.subLocality ?? '',
          locality: place.locality ?? '',
          subAdministrativeArea: place.subAdministrativeArea ?? '',
          administrativeArea: place.administrativeArea ?? '',
          postalCode: place.postalCode ?? '',
          country: place.country ?? '',
        );
      }
    } catch (e) {
      print("Failed to get address: $e");
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FEFF),
      appBar: AppbarWidget(title: 'गुनासो अनुरोध`'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Visibility(
                  visible: !(widget.arg.gunasoDetailDao?.isForUpdate ?? false),
                  child: Column(
                    children: [
                      ValueListenableBuilder<AddressModelGeoCoding?>(
                        valueListenable: addressNotifier,
                        builder: (context, address, child) {
                          return address != null
                              ? CardContainerWidget(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      KeyValuePairWidget(
                                        label: 'प्रदेश',
                                        value: address.administrativeArea,
                                        valueTextOptions: TextOptions(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      KeyValuePairWidget(
                                        label: 'जिल्ला',
                                        value: address.subAdministrativeArea,
                                        valueTextOptions: TextOptions(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      KeyValuePairWidget(
                                        label: 'नगरपालिका',
                                        value: address.locality,
                                        valueTextOptions: TextOptions(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      KeyValuePairWidget(
                                        label: 'टोल',
                                        value: address.subLocality,
                                        valueTextOptions: TextOptions(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ).padAll(),
                                )
                              : Text('ठेगाना लोड गर्दै...');
                        },
                      ),
                      SizedBox(height: 16),
                      _currentLatLng != null
                          ? Container(
                              height: 200,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r)),
                              child: FlutterMap(
                                options: MapOptions(
                                  initialCenter: LatLng(
                                      _currentPosition!.latitude,
                                      _currentPosition!.longitude),
                                  initialZoom: 15.0,
                                ),
                                children: [
                                  TileLayer(
                                    urlTemplate:
                                        "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                                    subdomains: ['a', 'b', 'c'],
                                    userAgentPackageName:
                                        'com.yajtech.suryabinayak',
                                  ),
                                  MarkerLayer(markers: [
                                    if (_currentLatLng != null)
                                      Marker(
                                        point: _currentLatLng!,
                                        child: Icon(
                                          Icons.location_pin,
                                          color: Colors.red,
                                          size: 40,
                                        ),
                                      ),
                                  ])
                                ],
                              ),
                            )
                          : Container(
                              height: 200,
                              child: Center(child: CircularProgressIndicator()),
                            ),
                      15.verticalSpace,
                    ],
                  ),
                ),
                ErrorApiMsgWidget(
                  defaultMessage:
                      'कृपया अनावश्यक गुनासो नपठाउनुहोस । अन्यथा, नियमानुसार आवश्यक कारबाही हुन सक्छ।',
                ),
                15.verticalSpace,

//
//

                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: RadioListTile<String>(
                        title: TextWidget('वार्ड'),
                        value: 'ward',
                        groupValue: _selectedOption,
                        onChanged: (value) {
                          setState(() {
                            _selectedOption = value!;
                          });
                        },
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: RadioListTile<String>(
                        title: TextWidget('विभाग'),
                        value: 'department',
                        groupValue: _selectedOption,
                        onChanged: (value) {
                          setState(() {
                            _selectedOption = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                BlocBuilder<DoitWardCubit, AbsNormalState<List<WardDao>>>(
                  builder: (context, state) {
                    return DropdownFieldWidget<WardDao>(
                      onChanged: (val) {
                        _wardNoController.text = (val?.wardNo ?? '').toString();
                      },
                      items: state.data ?? [],
                      labelText: 'वडा नं',
                      itemAsString: (val) => (val?.wardNo ?? '0').toString(),
                      validatorFunc: (p0) =>
                          FormValidator.fieldRequireValidator(
                              p0?.wardNo.toString()),
                    ).visible(
                      _selectedOption == 'ward',
                    );
                  },
                ),

                10.verticalSpace,
                BlocBuilder<DeparmentListCubit,
                    AbsPaginationState<List<DeparmentModel>>>(
                  builder: (context, state) {
                    return DropdownFieldWidget<DeparmentModel>(
                      onChanged: (val) {
                        _selectDepartment.value = val;
                      },
                      items: state.data ?? [],
                      labelText: 'विभाग',
                      validatorFunc: (p0) =>
                          FormValidator.fieldRequireValidator(p0?.nameEn),
                      itemAsString: (val) =>
                          (isEnglish ? val?.nameEn : val?.nameNp) ?? '',
                    )
                        .visible(
                          _selectedOption == 'department',
                        )
                        .padBottom(bottom: 10.h);
                  },
                ),

                ValueListenableBuilder(
                    valueListenable: _hideMobileNum,
                    builder: (_, val, __) {
                      return val
                          ? SizedBox.shrink()
                          : TextFieldWidget(
                              hintText: 'मोबाइल नम्बर प्रविष्ट गर्नुहोस्',
                              labelText: 'मोबाइल नम्बर',
                              maxLength: 10,
                              controller: _mobileController,
                              enabled: getIt<MyProfileCubit>()
                                      .state
                                      .myProfileState
                                      .data
                                      ?.mobileNo ==
                                  null,
                              keyboardType: TextInputType.phone,
                              validator: FormValidator.validatePhoneNumber,
                            );
                    }),
                ValueListenableBuilder(
                    valueListenable: _hideMobileNum,
                    builder: (_, val, __) {
                      return InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () => _hideMobileNum.value = !val,
                        child: Row(
                          children: [
                            Checkbox(
                              side: BorderSide(width: 1),
                              visualDensity: VisualDensity.compact,
                              fillColor: WidgetStateProperty.resolveWith<Color>(
                                  (Set<WidgetState> states) {
                                if (states.contains(WidgetState.disabled)) {
                                  return Colors.transparent;
                                }
                                return Colors.white;
                              }),
                              value: val,
                              onChanged: (val) {
                                _hideMobileNum.value = val ?? false;
                              },
                            ),
                            TextWidget('गुनासो गोप्य राख्ने हो?'),
                          ],
                        ),
                      );
                    }),

                10.verticalSpace,

                BlocBuilder<GunasoTypesListCubit,
                    AbsNormalState<List<GunasoTypeDao>>>(
                  builder: (context, state) {
                    return DropdownFieldWidget<GunasoTypeDao>(
                      labelText: 'गुनासो प्रकार',
                      popupTitle: 'गुनासो प्रकार चयन गर्नुहोस्',
                      hintText: 'गुनासो प्रकार चयन गर्नुहोस्',
                      onChanged: (val) {
                        _selectedGunasoType.value = val;
                      },
                      items: state.data ?? [],
                      validatorFunc: (p0) =>
                          FormValidator.fieldRequireValidator(p0?.nameEn),
                      itemAsString: (val) => val?.nameEn ?? '',
                      showSearchBox: true,
                    );
                  },
                ),

                // 10.verticalSpace,
                // TextFieldWidget(
                //   controller: _titleController,
                //   maxLines: 3,
                //   labelText: 'Title',
                //   validator: FormValidator.fieldRequireValidator,
                // ),
                10.verticalSpace,
                TextFieldWidget(
                  controller: _descriptionController,
                  maxLines: 3,
                  labelText: 'विवरण',
                  validator: FormValidator.fieldRequireValidator,
                ),
                10.verticalSpace,

                // if from update gunaso
                CardContainerWidget(
                  child: NetworkImageCacheWidget(
                    height: 100.h,
                    imageUrl: widget.arg.gunasoDetailDao?.filePath ?? '',
                  ).center().visible(
                        widget.arg.gunasoDetailDao?.filePath != null,
                      ),
                ),

                10.verticalSpace,
                // Media Preview Widget
                BlocBuilder<MediaStoreCubit, MediaModel?>(
                  builder: (context, state) {
                    return MediaPreviewWidget(
                      mediaModel: state,
                      onRemove: () {
                        context.read<MediaStoreCubit>().removeMedia();
                      },
                    );
                  },
                ),

                FancyUploadAttachmentWidget(
                  onTap: () async {
                    // await pickMedia(isVideoSelection: true);
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return ImagePickerCamGalleryWidget(
                          isVideo: true,
                        );
                      },
                    );
                  },
                ),

                // FancyUploadAttachmentWidget(
                //   onTap: () async {
                //     await pickMedia(isVideoSelection: false);
                //   },
                // ),
                20.verticalSpace,
                BlocBuilder<GunasoRequestCubit, AbsNormalState>(
                  builder: (context, state) {
                    return ButtonWidget(
                      absStatus: state.absNormalStatus,
                      title: 'पठाउनुहोस्!',
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<GunasoRequestCubit>().requestGunaso(
                                dto: GunasoRequestDto(
                                  isMobHidden: _hideMobileNum.value,
                                  latitude:
                                      _currentPosition?.latitude.toString(),
                                  longitude:
                                      _currentPosition?.longitude.toString(),
                                  id: widget.arg.gunasoDetailDao?.id.toString(),
                                  wardNo: _wardNoController.text,
                                  entityType: _selectedOption,
                                  deparmentId: _selectDepartment.value?.id,
                                  title: _selectedGunasoType.value?.nameNP ??
                                      _selectedGunasoType.value?.nameEn ??
                                      '',
                                  address:
                                      addressNotifier.value?.subLocality ?? '',
                                  description: _descriptionController.text,
                                  image: context
                                              .read<MediaStoreCubit>()
                                              .state
                                              ?.filePath !=
                                          null
                                      ? File(context
                                              .read<MediaStoreCubit>()
                                              .state
                                              ?.filePath ??
                                          '')
                                      : null,
                                  mobile: _hideMobileNum.value
                                      ? null
                                      : _mobileController.text,
                                  isForUpdate:
                                      widget.arg.gunasoDetailDao?.isForUpdate ??
                                          false,
                                  selectedGunasoType:
                                      _selectedGunasoType.value?.id,
                                ),
                              );
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
