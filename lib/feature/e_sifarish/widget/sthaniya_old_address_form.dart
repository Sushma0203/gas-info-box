// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '../model/sifarish_form_module.dart';
// import '../repo/sifarish_repo.dart';

// // ignore: must_be_immutable
// class SthaniyaOldAddressForm extends StatefulWidget {
//   SthaniyaOldAddressForm({Key? key, required this.field}) : super(key: key);
//   Fields field;

//   @override
//   _FullAddressFormState createState() => _FullAddressFormState();
// }

// class _FullAddressFormState extends State<SthaniyaOldAddressForm> {
//   // final addressRepo=GetIt.instance.get<AddressApiServices>();
//   SifarisRepoImpl addressRepo = SifarisRepoImpl();

//   ValueNotifier<bool> _isClear = ValueNotifier<bool>(false);
//   @override
//   void initState() {
//     super.initState();
//   }

//   changeField(String key, dynamic value) {
//     if (widget.field.currentValue == null) {
//       widget.field.currentValue = Map();
//     }
//     widget.field.currentValue[key] = value;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             widget.field.labelNp ?? "",
//             style: Theme.of(context).textTheme.titleSmall!.copyWith(
//                   fontSize: 18,
//                 ),
//           ),
//           10.verticalSpace,
//           ZoneDropdown(
//             onValue: (val) {
//               changeField('state', val);
//               _isClear.value = true;
//               setState(() {});
//             },
//           ),
//           // CustomDropDown<AddressModel>(
//           //   label: l10.states,
//           //   items: states,
//           //   itemAsString: (state) => isNepali ? state.nameNp : state.nameEn,
//           //   onChanged: (state) {
//           //     changeField('state', state.id);

//           //   },
//           //   selectedItems: _selectedState,
//           // ),
//           10.verticalSpace,
//           // CustomDropDown<AddressModel>(
//           //   label: l10.district,
//           //   enabled: enableField(l10.district),
//           //   items: districts,
//           //   itemAsString: (d) => isNepali ? d.nameNp ?? '' : d.nameEn ?? '',
//           //   selectedItems: _selectedDistrict,
//           //   onChanged: (d) {
//           //     changeField('district', d.id);
//           //     setState(() {
//           //       _selectedDistrict = d;
//           //       _selectedVdcMunicipalities = null;
//           //     });
//           //     fetchVdcMinicipalities();
//           //   },
//           // ),

//           ValueListenableBuilder(
//               valueListenable: _isClear,
//               builder: (context, clear, _) {
//                 return OldDistrictDropdown(
//                   isClear: true,
//                   enabled: widget.field.currentValue != null &&
//                       (widget.field.currentValue as Map).containsKey('state'),
//                   onValue: (val) {
//                     changeField('district', val);
//                     setState(() {});
//                   },
//                 );
//               }),
//           10.verticalSpace,
//           // CustomDropDown<AddressModel>(
//           //   enabled: enableField(
//           //     l10.vdc_municipality_label_text,
//           //   ),
//           //   label: l10.vdc_municipality_label_text,
//           //   selectedItems: _selectedVdcMunicipalities,
//           //   items: vdcMinicipalities,
//           //   onChanged: (vdc) {
//           //     changeField('municipality', vdc.id);
//           //     setState(() {
//           //       _selectedVdcMunicipalities = vdc;
//           //     });
//           //   },
//           //   itemAsString: (vdc) =>
//           //       isNepali ? vdc.nameNp ?? '' : vdc.nameEn ?? '',
//           // ),

//           ValueListenableBuilder(
//               valueListenable: _isClear,
//               builder: (context, clear, _) {
//                 return OldLocalBodyDropdown(
//                     isClear: true,
//                     enabled: widget.field.currentValue != null &&
//                         (widget.field.currentValue as Map)
//                             .containsKey('district'),
//                     onValue: (val) {
//                       changeField('municipality', val);
//                       setState(() {});
//                     });
//               }),
//           10.verticalSpace,
//           Row(
//             children: [
//               Expanded(
//                 flex: 2,
//                 child: CustomTextFormField(
//                   keyboardType: TextInputType.number,
//                   onChanged: (v) {
//                     changeField(
//                         widget.field.key!.contains("old_address")
//                             ? "permanent_ward_no"
//                             : 'ward_no',
//                         v);
//                   },
//                   label: l10.wardNo,
//                 ),
//               ),
//               SizedBox(
//                 width: 05,
//               ),
//               Expanded(
//                   flex: 3,
//                   child: CustomTextFormField(
//                     onChanged: (v) {
//                       changeField('house_no', v);
//                     },
//                     label: l10.house_no,
//                   ))
//             ],
//           ),
//           10.verticalSpace,
//           CustomTextFormField(
//             keyboardType: TextInputType.text,
//             onChanged: (v) {
//               changeField("street_address", v);
//             },
//             label: l10.street_address,
//           ),
//         ],
//       ),
//     );
//   }
// }
