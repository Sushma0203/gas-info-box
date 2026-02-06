import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/info_message/info_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_cam_gallery_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/media_preview_widget.dart';

import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/mixin/media/media_mixin.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/full_address_placemark_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/emegency_alert_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alert_request_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/widget/mobile_number_input_dialog.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class AlertScreenArgs {
  final EmergencyDao? emergencyDao;
  final bool isFromComplaint;

  AlertScreenArgs({
    this.emergencyDao,
    this.isFromComplaint = false,
  });
}

class EmergencyAlertScreen extends StatefulWidget {
  final AlertScreenArgs arg;

  const EmergencyAlertScreen({super.key, required this.arg});
  @override
  _EmergencyAlertScreenState createState() => _EmergencyAlertScreenState();
}

class _EmergencyAlertScreenState extends State<EmergencyAlertScreen>
    with MediaMixin {
  Position? _currentPosition;
  LatLng? _currentLatLng;

  String? _selectedSubject; // To store the selected subject
  String? _description; // To store the description entered

  File? _currentFile;

  ValueNotifier<AddressModelGeoCoding?> addressNotifier =
      ValueNotifier<AddressModelGeoCoding?>(null);

  // Method to get the current location of the user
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

    fetchAddress(position); // Call once when position is fetched

    setState(() {
      _currentPosition = position;
      _currentLatLng = LatLng(position.latitude, position.longitude);
    });
  }

  final TextEditingController _descriptionController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _getCurrentLocation(); // Fetch current location when the screen loads
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _descriptionController.dispose();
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
      appBar: AppbarWidget(
        // leading: IconButton(
        //   icon: Icon(Icons.),
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        // ),
        title: widget.arg.emergencyDao?.nameNe ?? '',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // complaint form
                // if (widget.arg.isFromComplaint) ...{
                //   Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     mainAxisSize: MainAxisSize.min,
                //     children: [
                //       // Subject Dropdown
                //       TextWidget(
                //         "Subject",
                //       ),
                //       SizedBox(height: 8),
                //       DropdownButtonFormField<String>(
                //         value: _selectedSubject,
                //         items: [
                //           "Road Repair",
                //           "Water Supply Issue",
                //           "Street Light Not Working",
                //           "Garbage Collection",
                //           "Other",
                //         ].map((subject) {
                //           return DropdownMenuItem(
                //             value: subject,
                //             child: Text(subject),
                //           );
                //         }).toList(),
                //         onChanged: (value) {
                //           setState(() {
                //             _selectedSubject = value;
                //           });
                //         },
                //         validator: (value) => value == null || value.isEmpty
                //             ? "Please select a subject"
                //             : null,
                //         decoration: InputDecoration(
                //           enabledBorder: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(10),
                //           ),
                //           border: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(10),
                //           ),
                //           contentPadding: EdgeInsets.symmetric(horizontal: 12),
                //         ),
                //       ),
                //       SizedBox(height: 16),
                //       // Description Text Field
                //       Text(
                //         "Description",
                //         style: TextStyle(
                //           fontSize: 16,
                //           fontWeight: FontWeight.bold,
                //           color: getColorByTheme(
                //             context: context,
                //             colorClass: AppColors.blackColor,
                //           ),
                //         ),
                //       ),
                //       SizedBox(height: 8),
                //       TextFieldWidget(
                //         maxLines: 5,
                //         onChanged: (value) => _description = value,
                //         validator: (value) => value == null || value.isEmpty
                //             ? "Please enter a description"
                //             : null,
                //       ),

                //       SizedBox(height: 20),

                //       // Submit Button
                //       // SizedBox(
                //       //   width: double.infinity,
                //       //   child: ElevatedButton(
                //       //     onPressed: () {
                //       //       if (_formKey.currentState?.validate() ?? false) {
                //       //         widget.onSubmit(
                //       //           _selectedSubject!,
                //       //           _description!,
                //       //         );
                //       //         ScaffoldMessenger.of(context).showSnackBar(
                //       //           SnackBar(
                //       //             content: Text("Complaint submitted successfully!"),
                //       //             backgroundColor: Colors.green,
                //       //           ),
                //       //         );
                //       //       }
                //       //     },
                //       //     style: ElevatedButton.styleFrom(
                //       //       padding: EdgeInsets.symmetric(vertical: 14),
                //       //       shape: RoundedRectangleBorder(
                //       //         borderRadius: BorderRadius.circular(10),
                //       //       ),
                //       //     ),
                //       //     child: Text(
                //       //       "Submit Complaint",
                //       //       style: TextStyle(fontSize: 16),
                //       //     ),
                //       //   ),
                //       // )
                //     ],
                //   ),
                //   // ComplaintFormWidget(
                //   //   onSubmit: (subject, description) {
                //   //     // Handle the submitted data here
                //   //     print("Subject: $subject");
                //   //     print("Description: $description");
                //   //   },
                //   // subjects: [
                //   //   "Road Repair",
                //   //   "Water Supply Issue",
                //   //   "Street Light Not Working",
                //   //   "Garbage Collection",
                //   //   "Other",
                //   // ],
                //   // )
                // },
                // // Current Location Text

                InfoViewWidget(
                  maxLines: 6,
                  msg:
                      'नगरपालिकाभित्र ${widget.arg.emergencyDao?.nameNe}को जानकारी दिनुहोस्, जसले सुरक्षित व्यवस्थापनमा सहयोग पुर्‍याउँछ।”',
                ),
                10.verticalSpace,
                ValueListenableBuilder<AddressModelGeoCoding?>(
                  valueListenable: addressNotifier,
                  builder: (context, address, child) {
                    return address != null
                        ? CardContainerWidget(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                KeyValuePairWidget(
                                  label: 'Province/State',
                                  value: address.administrativeArea,
                                ),
                                KeyValuePairWidget(
                                  label: 'District',
                                  value: address.subAdministrativeArea,
                                ),
                                KeyValuePairWidget(
                                  label: 'Municipality',
                                  value: address.locality,
                                ),

                                KeyValuePairWidget(
                                  label: 'Tole',
                                  value: address.subLocality,
                                ),

                                // Add other fields here
                              ],
                            ).padAll(),
                          )
                        : Text('Loading address...');
                  },
                ),

                SizedBox(height: 16),

                // Map Widget
                _currentLatLng != null
                    ? Container(
                        height: 200,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r)),
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter: LatLng(_currentPosition!.latitude,
                                _currentPosition!.longitude),
                            initialZoom: 15.0,
                          ),
                          children: [
                            TileLayer(
                              urlTemplate:
                                  "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                              subdomains: ['a', 'b', 'c'],
                              userAgentPackageName: 'com.yajtech.suryabinayak',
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

                ErrorApiMsgWidget(
                  defaultMessage:
                      'कृपया नक्कली सुचना नपठाउनुहोस, तपाईलाई कारबाही हुनसक्छ|',
                ),

                15.verticalSpace,
                // Remarks Field
                TextFieldWidget(
                  controller: _descriptionController,
                  maxLines: 3,
                  labelText: 'Description (वर्णन थप्नुहोस्)',
                  validator: FormValidator.fieldRequireValidator,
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

                20.verticalSpace,

                // Buttons: Upload Photo and Alert Button
                BlocBuilder<EmergencyAlertRequestCubit, AbsNormalState>(
                  builder: (context, state) {
                    return ButtonWidget(
                      absStatus: state.absNormalStatus,
                      title: 'सुचना पठाउनुहोस्!',
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          if ((widget.arg.emergencyDao?.isMobileNoRequired ??
                                  false) &&
                              getIt<MyProfileCubit>()
                                      .state
                                      .myProfileState
                                      .data ==
                                  null) {
                            showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (ctx) {
                                return MobileNumberInputDialog(
                                  onSubmit: (String mobileNumber) {
                                    MediaModel? file =
                                        context.read<MediaStoreCubit>().state;
                                    context
                                        .read<EmergencyAlertRequestCubit>()
                                        .requestAlert(
                                          isToRefresh: true,
                                          dto: EmergecyAlertDto(
                                            id: widget.arg.emergencyDao?.id ??
                                                0,
                                            description:
                                                _descriptionController.text,
                                            image: file != null
                                                ? File(file.filePath ?? '')
                                                : null,
                                            mobile: mobileNumber,
                                            latitude: _currentPosition?.latitude
                                                .toString(),
                                            longitude: _currentPosition
                                                ?.longitude
                                                .toString(),
                                            address: addressNotifier
                                                .value?.subLocality
                                                .toString(),
                                          ),
                                        );
                                  },
                                );
                              },
                            );
                          } else {
                            MediaModel? file =
                                context.read<MediaStoreCubit>().state;
                            context
                                .read<EmergencyAlertRequestCubit>()
                                .requestAlert(
                                  isToRefresh: true,
                                  dto: EmergecyAlertDto(
                                    id: widget.arg.emergencyDao?.id ?? 0,
                                    description: _descriptionController.text,
                                    image: file != null
                                        ? File(file.filePath ?? '')
                                        : null,
                                    mobile: getIt<MyProfileCubit>()
                                        .state
                                        .myProfileState
                                        .data
                                        ?.mobileNo,
                                    latitude:
                                        _currentPosition?.latitude.toString(),
                                    longitude:
                                        _currentPosition?.longitude.toString(),
                                    address: addressNotifier.value?.subLocality
                                        .toString(),
                                  ),
                                );
                          }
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
