import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/service/file_service.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:image_picker/image_picker.dart';

class CustomFileUploader extends StatefulWidget {
  final String label;
  final String? hintText;
  final bool needValidation;
  final bool editable;
  final AutovalidateMode? autoValidateMode;
  final Function(String string)? onValidate;
  final void Function(File file) onFileSelected;
  final void Function()? onClear;
  final String? initialLocalFilePath;

  CustomFileUploader({
    required this.label,
    this.needValidation = false,
    required this.onFileSelected,
    this.onClear,
    this.onValidate,
    this.autoValidateMode,
    this.editable = false,
    this.hintText,
    this.initialLocalFilePath,
  });

  @override
  _CustomFileUploaderState createState() => _CustomFileUploaderState();
}

class _CustomFileUploaderState extends State<CustomFileUploader> {
  File? pickedFile;
  var controller = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        // try{
        // var filePickerResult=await  FilePicker.platform.pickFiles();
        // if(filePickerResult!=null && filePickerResult.files.length>0){
        //   pickedFile=File(filePickerResult.files[0].path!);
        //   controller.text = pickedFile!.path.replaceAll("com./", "");
        //   setState(() {
        //   });
        //   widget.onFileSelected(pickedFile!);
        // }
        //
        // }catch(e){
        //
        // }
        File? file = await ImagePicker()
            .pickMedia()
            .then((value) => value != null ? File(value.path) : null);
        // (showFilePicker: true);
        // if (file != null) {
        //   pickedFile = file;
        //   if (file.path.contains(".png") ||
        //       file.path.contains(".jpg") ||
        //       file.path.contains(".jpeg") ||
        //       pickedFile!.path.contains(".svg")) {
        //     // var croppedImage = await showDialog(
        //     //     context: context,
        //     //     builder: (context) {
        //     //       return ImageCropDialog(file);
        //     //     });
        //     var croppedImage = pickedFile;
        //     if (croppedImage != null) {
        //       pickedFile = croppedImage;
        //       print("pickFile $pickedFile");

        //       setState(() {});
        //     }
        //   } else {
        //     pickedFile = file;
        //     setState(() {});
        //   }
        //   controller.text = pickedFile!.path.replaceAll("com./", "");
        //   widget.onFileSelected(pickedFile!);
        //   setState(() {});

        if (file != null) {
          // Pass file to FileService
          final processedFile = await FileService.handleFile(file);

          if (processedFile == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("File must be less than 1.5 MB")),
            );
            return;
          }

          pickedFile = processedFile;

          if (file.path.contains(".png") ||
              file.path.contains(".jpg") ||
              file.path.contains(".jpeg") ||
              pickedFile!.path.contains(".svg")) {
            // your existing crop logic
            var croppedImage = pickedFile;
            if (croppedImage != null) {
              pickedFile = croppedImage;
              setState(() {});
            }
          } else {
            pickedFile = processedFile;
            setState(() {});
          }

          controller.text = pickedFile!.path.replaceAll("com./", "");
          widget.onFileSelected(pickedFile!);
          setState(() {});
        }
      },
      child: ShadowBorderContainer(
        // radius: Radius.circular(10.r),
        // borderType: BorderType.RRect,
        // color: AppColors.blackColor,
        // dashPattern: [
        //   6,
        //   6,
        // ],
        // strokeWidth: 0.5,
        child: Container(
          padding: EdgeInsets.all(10.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13.sp,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.lightGreyColor.lightModeColor
                          : AppColors.darkGreyColor.lightModeColor,
                    ),
              ),
              if (widget.initialLocalFilePath != null) ...{
                Image.network(
                  widget.initialLocalFilePath!,
                  width: MediaQuery.of(context).size.width / 1.2,
                  height: 200,
                ),
              } else if (pickedFile != null &&
                  (!pickedFile!.path.contains(".pdf") &&
                      !pickedFile!.path.contains(".txt") &&
                      !pickedFile!.path.contains(".file") &&
                      !pickedFile!.path.contains(".doc") &&
                      !pickedFile!.path.contains(".docx"))) ...{
                15.verticalSpace,
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Image.file(
                    pickedFile!,
                    width: MediaQuery.of(context).size.width / 1.2,
                    height: 200,
                  ),
                ),
              },
              AbsorbPointer(
                absorbing:
                    (pickedFile != null || widget.editable) ? false : true,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    15.verticalSpace,
                    Icon(Icons.attach_file),
                    TextFormField(
                      controller: controller,
                      // enabled: false,
                      readOnly: true,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: TextStyle(
                        fontSize: 11.sp,
                      ),
                      decoration: InputDecoration(
                          filled: false,
                          fillColor: AppColors.greyColor.lightModeColor
                              .withOpacity(0.3),
                          hintText: widget.hintText ??
                              "Uploaded file size should be less than 1MB.",
                          hintStyle: TextStyle(
                            fontSize: 11.sp,
                            color: AppColors.primaryColor.lightModeColor,
                          ),
                          labelStyle: TextStyle(
                            fontSize: 11.sp,
                            color: AppColors.primaryColor.lightModeColor,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(),
                          disabledBorder:
                              OutlineInputBorder(borderSide: BorderSide.none),
                          suffixIcon: pickedFile != null
                              ? IconButton(
                                  icon: Icon(Icons.close),
                                  onPressed: () {
                                    if (widget.onClear != null) {
                                      widget.onClear!();
                                    }
                                    pickedFile = null;
                                    controller.text = "";

                                    setState(() {});
                                  },
                                )
                              : null),

                      validator: (v) {
                        if (widget.needValidation) {
                          if (v!.isEmpty) {
                            return 'This field is required';
                          }
                          return null;
                        }
                        if (v!.isNotEmpty && widget.onValidate != null) {
                          return widget.onValidate!(v);
                        }

                        return null;
                      },
                    )
                  ],
                ),
                // TextFormField(
                //   controller: controller,
                //   // enabled: false,
                //   autovalidateMode: widget.autoValidateMode,
                //   readOnly: true,

                //   decoration: InputDecoration(
                //       filled: false,
                //       fillColor: AppColors.greyColor.withAlpha(30),
                //       // labelText: widget.label,
                //       border: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(8),
                //           borderSide: BorderSide.none),
                //       focusedBorder: OutlineInputBorder(),
                //       disabledBorder:
                //           OutlineInputBorder(borderSide: BorderSide.none),
                //       prefixIcon: Icon(Icons.attach_file),
                //       suffixIcon: pickedFile != null
                //           ? CircleIconButton(
                //               onPressed: () {
                //                 if (widget.onClear != null) {
                //                   widget.onClear!();
                //                 }
                //                 pickedFile = null;
                //                 controller.text = "";

                //                 setState(() {});
                //               },
                //             )
                //           : null),

                //   validator: (v) {
                //     if (widget.needValidation) {
                //       if (v!.isEmpty) {
                //         return l10.required;
                //       }
                //       return null;
                //     }
                //     if (v!.isNotEmpty && widget.onValidate != null) {
                //       return widget.onValidate!(v);
                //     }

                //     return null;
                //   },
                // ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
