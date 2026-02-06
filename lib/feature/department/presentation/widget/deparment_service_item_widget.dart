import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_service_model.dart';

class DeparmentmodelItemWidget extends StatefulWidget {
  final DeparmentServiceModel model;
  final int? count;
  const DeparmentmodelItemWidget({super.key, required this.model, this.count});

  @override
  State<DeparmentmodelItemWidget> createState() =>
      _DeparmentmodelItemWidgetState();
}

class _DeparmentmodelItemWidgetState extends State<DeparmentmodelItemWidget> {
  ValueNotifier<bool> _isServiceExpanded = ValueNotifier(false);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      builder: (context, isExpanded, _) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7.r),
            color: AppColors.primaryColor.lightModeColor,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleSection(
                isExpanded: isExpanded,
              ),
              _buildServiceItemWidget(
                isExpanded: isExpanded,
              ),
            ],
          ),
        );
      },
      valueListenable: _isServiceExpanded,
    );
  }

  // Title Section
  Widget _buildTitleSection({bool isExpanded = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextWidget(
            !isEnglish
                ? ((widget.model.nameNp ?? widget.model.nameEn) ?? '')
                : ((widget.model.nameEn ?? widget.model.nameNp) ?? ''),
            textType: TextTypeConstants.title,
            color: AppColors.whiteColor,
          ),
        ),
        Icon(
          isExpanded ? Icons.expand_less : Icons.expand_more,
          color: getColorByTheme(
            context: context,
            colorClass: AppColors.whiteColor,
          ),
        ),
      ],
    )
        .padHorizontal(
          horizontal: 10.w,
        )
        .padVertical(vertical: 10.h)
        .onTap(() {
      _isServiceExpanded.value = !_isServiceExpanded.value;
    });
  }

  // Expandable Section Widget
  Widget _buildServiceItemWidget({bool isExpanded = false}) {
    return Card(
      color: AppColors.whiteColor.lightModeColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoItem("सेवा दिने कार्यालय  ",
              (widget.model.serviceProvideOffice ?? '--').toString()),
          // room
          if (widget.model.serviceRoom != null &&
              (widget.model.serviceRoom?.isNotEmpty ?? false))
            _buildInfoItem("सेवा दिने कार्यालय कोठा",
                (widget.model.serviceRoom ?? '--').toString()),
          if (widget.model.serviceResponsiblePerson != null &&
              (widget.model.serviceResponsiblePerson?.isNotEmpty ?? false))
            _buildInfoItem("जिम्मेवार व्यक्ती",
                widget.model.serviceResponsiblePerson ?? '--'),
          _buildInfoItem(
              "सेवा समय", (widget.model.timelineNp ?? '--').toString()),
          _buildInfoItem("सेवा दस्तुर ",
              'Rs ${(widget.model.serviceCharge ?? '--').toString()}'),
          5.verticalSpace,
          _buildDocumentTypesSection(),
          5.verticalSpace,
          buildProcessingSteps(),
        ],
      ).padAll().visible(
            isExpanded,
          ),
    );
  }

  // Info Item for Key-Value Pair
  Widget _buildInfoItem(String title, String value) {
    return KeyValuePairWidget(
      label: title,
      value: value,
      valueTextOptions: TextOptions(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // Processing Steps Section (expandable)
  Widget buildProcessingSteps() {
    // Local state for expanding steps
    final ValueNotifier<bool> _showSteps = ValueNotifier(false);

    final steps = (isEnglish
            ? widget.model.serviceProcess?.nameEn
            : widget.model.serviceProcess?.nameNp) ??
        [];

    if (steps.isEmpty) return SizedBox.shrink();

    return ValueListenableBuilder<bool>(
      valueListenable: _showSteps,
      builder: (context, show, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ButtonWidget(
              title: 'प्रक्रिया चरणहरू:',
              fontSize: 14.sp,
              width: 120.w,
              onTap: () => _showSteps.value = !show,
            ),
            6.verticalSpace,
            if (show)
              ...steps
                  .map(
                    (e) => TextWidget(
                      '• $e',
                      textType: TextTypeConstants.custom,
                      textOptions: TextOptions(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ).padBottom(bottom: 4.h),
                  )
                  .toList(),
          ],
        );
      },
    );
  }

  // Document Types Section
  Widget _buildDocumentTypesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        10.verticalSpace,
        TextWidget(
          'आवश्यक कागजातहरू:',
          textType: TextTypeConstants.custom,
          textOptions: TextOptions(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        5.verticalSpace,
        Wrap(
          // crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: widget.model.documentTypesInfo
                  ?.map((doc) => Row(
                            children: [
                              Image.asset(AssetSource
                                  .defaultAssetsSource.navigationPng),
                              5.horizontalSpace,
                              Expanded(
                                  child: TextWidget(doc,
                                      textType: TextTypeConstants.custom,
                                      textOptions: TextOptions(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w500,
                                      )))
                            ],
                          ).padBottom(bottom: 6.h)
                      // Chip(
                      //       backgroundColor: getColorByTheme(
                      //         context: context,
                      //         colorClass: AppColors.whiteColor,
                      //       ),
                      //       side: BorderSide(width: 0.3),
                      //       avatar: Icon(Icons.attachment),
                      //       label: TextWidget(doc),
                      //     ),
                      )
                  .toList() ??
              [],
        ),
      ],
    );
  }
}
