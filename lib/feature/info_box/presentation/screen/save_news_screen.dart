import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_cam_gallery_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/media_preview_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alert_request_cubit.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/save_news_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/save_news_cubit.dart';

class SaveNewsScreen extends StatefulWidget {
  const SaveNewsScreen({super.key});

  @override
  State<SaveNewsScreen> createState() => _SaveNewsScreenState();
}

class _SaveNewsScreenState extends State<SaveNewsScreen> {
  final TextEditingController _titleEnController = TextEditingController();
  final TextEditingController _titleNeController = TextEditingController();

  final TextEditingController _remarkEnController = TextEditingController();
  final TextEditingController _remarkNeController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  initState() {
    super.initState();

    // Initialize the MediaStoreCubit to remove any previous media

    getIt<SaveNewsCubit>().resetState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'समाचार पोस्ट गर्नुहोस्',
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'शीर्षक नेपालिमा',
                  controller: _titleNeController,
                  validator: FormValidator.fieldRequireValidator,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'शीर्षक अंग्रेजीमा',
                  controller: _titleEnController,
                  validator: FormValidator.fieldRequireValidator,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'विवरण नेपालिमा',
                  controller: _remarkNeController,
                  maxLines: 4,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'विवरण अंग्रेजीमा',
                  controller: _remarkEnController,
                  maxLines: 4,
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
                10.verticalSpace,

                // Buttons: Upload Photo and Alert Button
                BlocBuilder<SaveNewsCubit, AbsNormalState>(
                    builder: (context, state) {
                  return ButtonWidget(
                      absStatus: state.absNormalStatus,
                      title: 'पेश गर्नुहोस्',
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          MediaModel? file =
                              context.read<MediaStoreCubit>().state;

                          getIt<SaveNewsCubit>().saveNews(
                            dto: SaveNewsDao(
                              title: _titleEnController.text,
                              description: _remarkEnController.text,
                              descriptionNe: _remarkNeController.text,
                              titleNe: _titleEnController.text,
                              image:
                                  file?.attachmentType != AttachmentType.video
                                      ? File(file?.filePath ?? '')
                                      : null,
                              video:
                                  file?.attachmentType == AttachmentType.video
                                      ? File(file?.filePath ?? '')
                                      : null,
                            ),
                          );
                        }
                      });
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
