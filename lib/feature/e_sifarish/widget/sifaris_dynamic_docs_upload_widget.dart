import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_cam_gallery_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/media_preview_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifarish_form_module.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/custom_file_uploader_widget.dart';

class SifarisDynamicDocUploadWidget extends StatefulWidget {
  final List<SifarishDocuments> docsList;
  const SifarisDynamicDocUploadWidget({
    super.key,
    required this.docsList,
  });

  @override
  State<SifarisDynamicDocUploadWidget> createState() =>
      _SifarisDynamicDocUploadWidgetState();
}

class _SifarisDynamicDocUploadWidgetState
    extends State<SifarisDynamicDocUploadWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: widget.docsList.length,
      itemBuilder: (context, index) {
        SifarishDocuments item = widget.docsList[index];
        if (item.type == 'view') {
          return _buildViewModeWidget(item);
        } else {
          return ScreenPadding(
            child: CustomFileUploader(
                needValidation: item.required ?? false,
                label: isEnglish ? item.labelEn ?? "" : item.labelNp ?? "",
                onFileSelected: (file) {
                  widget.docsList[index].selectedFile = file;
                }),
          );
          // return ScreenPadding(
          //   child: Column(
          //     children: [
          //       BlocBuilder<MediaStoreCubit, MediaModel?>(
          //           builder: (context, state) {
          //         return MediaPreviewWidget(
          //           mediaModel: state,
          //           onRemove: () {
          //             context.read<MediaStoreCubit>().removeMedia();
          //           },
          //         );
          //       }),
          //       10.verticalSpace,
          //       FancyUploadAttachmentWidget(
          //           title: isEnglish ? item.labelEn ?? '' : item.labelNp ?? '',
          //           description: 'समर्थित ढाँचाहरू: JPG, PNG,',
          //           onTap: () async {
          //             // await pickMedia(isVideoSelection: true);
          //             showModalBottomSheet(
          //               context: context,
          //               builder: (context) {
          //                 return ImagePickerCamGalleryWidget(
          //                   isVideo: true,
          //                 );
          //               },
          //             );
          //           }),
          //     ],
          //   ),
          // );
        }
      },
    );
  }

// change localization from en ne file here
  Widget _buildViewModeWidget(SifarishDocuments item) {
    return ScreenPadding(
      child: ShadowBorderContainer(
          child: Container(
        padding: EdgeInsets.all(10.r),
        child: Column(
          children: [
            Text(
              (isEnglish ? item.labelNp : item.labelNp) ?? '',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13.sp,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.lightGreyColor.lightModeColor
                        : AppColors.darkGreyColor.lightModeColor,
                  ),
            ),
            KeyValuePairWidget(
                label: (isEnglish ? item.fiscalYearCode : "आर्थिक वर्ष") ?? '',
                value: item.fiscalYearCode ?? '--'),
            KeyValuePairWidget(
                label: (isEnglish ? item.receiptNo : "रसिद नं") ?? '',
                value: item.receiptNo ?? '--'),
            KeyValuePairWidget(
                label: (isEnglish ? item.receiptDateBs : "रसिद मिति") ?? '',
                value: item.receiptDateBs ?? '--'),
          ],
        ),
      )),
    );
  }
}
