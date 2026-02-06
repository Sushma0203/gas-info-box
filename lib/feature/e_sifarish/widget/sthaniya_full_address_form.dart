import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/feature/e_sifarish/model/profile_model/address_model.dart';
import '../model/sifarish_form_module.dart';
import '../repo/sifarish_repo.dart';

List<AddressModel>? states;
List<AddressModel>? districts;
List<AddressModel>? vdcMinicipalities;

// ignore: must_be_immutable
class SthaniyaNewAddressForm extends StatefulWidget {
  SthaniyaNewAddressForm(
      {Key? key,
      required this.field,
      this.initialStateId,
      this.initialDistrictId,
      this.initialMunicipalityId,
      this.initialWardNo,
      this.copySameAsPermanent = false,
      this.initialDistrictName,
      this.initialMunicipalityName,
      this.initialStateName,
      this.showProvince = true,
      this.initialHouseNo,
      this.isForKyc = false,
      this.initialStreetAddress})
      : super(key: key);
  Fields field;
  TextEditingController? initialStateId;
  TextEditingController? initialDistrictId;
  TextEditingController? initialMunicipalityId;
  TextEditingController? initialStateName;
  TextEditingController? initialDistrictName;
  TextEditingController? initialMunicipalityName;
  TextEditingController? initialWardNo;
  TextEditingController? initialHouseNo;
  TextEditingController? initialStreetAddress;
  final bool showProvince;
  final bool copySameAsPermanent;
  final bool isForKyc;

  @override
  _FullAddressFormState createState() => _FullAddressFormState();
}

class _FullAddressFormState extends State<SthaniyaNewAddressForm> {
  // final addressRepo=GetIt.instance.get<AddressApiServices>();
  AddressModel? _selectedState;
  AddressModel? _selectedDistrict;
  AddressModel? _selectedVdcMunicipalities;

  SifarisRepoImpl addressRepo = SifarisRepoImpl();
  @override
  void initState() {
    super.initState();
    fetchStates();
    print("IsEnglish: $isEnglish");
    // if (widget.copySameAsPermanent) {
    //   fetchDistrict();
    //   fetchVdcMinicipalities();
    // }
  }

  String? dropdownRequiredValidator<T>(T? value) {
    if (value == null) {
      return 'यो फिल्ड आवश्यक छ'; // "This field is required" in Nepali
    }
    return null; // valid
  }

  fetchStates() async {
    states = await addressRepo.getProvince();
    setState(() {});
  }

  fetchDistrict() async {
    if (_selectedState != null) {
      districts = await addressRepo
          .getDistrictByProvinceId(_selectedState!.id.toString());
    }
    setState(() {});
  }

  fetchVdcMinicipalities() async {
    if (_selectedDistrict != null) {
      vdcMinicipalities = await addressRepo
          .getLocalBodyByDistrict(_selectedDistrict!.id.toString());
    }
    setState(() {});
  }

  changeField(String key, dynamic value) {
    if (widget.field.currentValue == null) {
      widget.field.currentValue = Map();
    }
    widget.field.currentValue[key] = value;
  }

  bool enableField(String fieldName) {
    if (fieldName == 'district') {
      if (widget.showProvince == false) {
        return true;
      }
      return _selectedState != null;
    } else if (fieldName == 'vdc_municipality_label_text') {
      return _selectedState != null && _selectedDistrict != null;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    bool isNepali =
        Localizations.localeOf(context).languageCode == 'en' ? false : true;

    return Container(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.showProvince) ...[
            Text(
              (isNepali ? widget.field.labelNp : widget.field.labelEn) ?? "",
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    fontSize: 18,
                  ),
            ),
            10.verticalSpace,
            DropdownFieldWidget<AddressModel>(
              labelText: 'प्रदेश',
              items: states ?? [],
              itemAsString: (state) =>
                  isEnglish ? state?.nameEn ?? '' : state?.nameNp ?? '',
              onChanged: (state) {
                changeField('state', state?.id);
                setState(() {
                  _selectedState = state;
                  _selectedDistrict = null;
                  _selectedVdcMunicipalities = null;
                  widget.initialStateId?.text = state?.id.toString() ?? '';
                  widget.initialStateName?.text =
                      isNepali ? state?.nameNp ?? '' : state?.nameEn ?? '';
                });
                fetchDistrict();
              },
              selectedItem: states?.firstWhereOrNull(
                      (e) => widget.initialStateId?.text == e.id.toString()) ??
                  _selectedState,
              validatorFunc: dropdownRequiredValidator,
            ),
            10.verticalSpace,
          ],
          DropdownFieldWidget<AddressModel>(
            labelText: 'जिल्ला',
            enabled: widget.copySameAsPermanent
                ? widget.copySameAsPermanent
                : enableField('district'),
            items: districts ?? [],
            itemAsString: (d) => isNepali ? d?.nameNp ?? '' : d?.nameEn ?? '',
            selectedItem: districts?.firstWhereOrNull(
                    (e) => widget.initialDistrictId?.text == e.id.toString()) ??
                _selectedDistrict,
            onChanged: (d) {
              changeField('district', d?.id);
              setState(() {
                _selectedDistrict = d;
                _selectedVdcMunicipalities = null;
              });
              widget.initialDistrictId?.text = d?.id.toString() ?? '';
              widget.initialDistrictName?.text =
                  isNepali ? d?.nameNp ?? '' : d?.nameEn ?? '';
              fetchVdcMinicipalities();
            },
            validatorFunc: dropdownRequiredValidator,
          ),
          10.verticalSpace,
          DropdownFieldWidget<AddressModel>(
            enabled: widget.copySameAsPermanent
                ? widget.copySameAsPermanent
                : enableField(
                    'vdc_municipality_label_text',
                  ),
            labelText: 'गा.पा./न.पा.',
            selectedItem: vdcMinicipalities?.firstWhereOrNull((e) =>
                    widget.initialMunicipalityId?.text == e.id.toString()) ??
                _selectedVdcMunicipalities,
            items: vdcMinicipalities ?? [],
            onChanged: (vdc) {
              changeField('municipality', vdc?.id);
              setState(() {
                _selectedVdcMunicipalities = vdc;
              });
              widget.initialMunicipalityId?.text = vdc?.id.toString() ?? '';
              widget.initialMunicipalityName?.text =
                  isNepali ? vdc?.nameNp ?? '' : vdc?.nameEn ?? '';
            },
            validatorFunc: dropdownRequiredValidator,
            itemAsString: (vdc) =>
                isNepali ? vdc?.nameNp ?? '' : vdc?.nameEn ?? '',
          ),
          10.verticalSpace,
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextFieldWidget(
                  controller: widget.initialWardNo,
                  keyboardType: TextInputType.number,
                  onChanged: (v) {
                    changeField(
                        widget.field.key!.contains("old_address")
                            ? "permanent_ward_no"
                            : 'ward_no',
                        v);
                    widget.initialWardNo?.text = v.toString();
                  },
                  labelText: 'वडा नंं.',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'यो फिल्ड आवश्यक छ';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(
                width: 05,
              ),
              if (widget.isForKyc) ...{
                SizedBox(),
              } else ...{
                Expanded(
                    flex: 3,
                    child: TextFieldWidget(
                      initialValue: widget.initialHouseNo?.text,
                      onChanged: (v) {
                        changeField('house_no', v);
                        widget.initialHouseNo?.text = v.toString();
                      },
                      labelText: 'घर नं.',
                    ))
              }
            ],
          ),
          if (!widget.isForKyc) ...{
            10.verticalSpace,
            TextFieldWidget(
              initialValue: widget.initialStreetAddress?.text,
              keyboardType: TextInputType.text,
              onChanged: (v) {
                changeField("street_address", v);
                widget.initialStreetAddress?.text = v.toString();
              },
              labelText: 'टोल',
            ),
          }
        ],
      ),
    );
  }
}
