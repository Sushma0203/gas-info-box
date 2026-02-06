import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/profile/domain/dao/profile_content_model.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/profile_content_item_widget.dart';

class AboutUsContentWidget extends StatefulWidget {
  const AboutUsContentWidget({super.key});

  @override
  State<AboutUsContentWidget> createState() => _AboutUsContentWidgetState();
}

class _AboutUsContentWidgetState extends State<AboutUsContentWidget> {
  List<ProfileContentModel> list = [
    ProfileContentModel(
      title: 'नियम र सर्तहरू',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.policy,
      routeName: RouteName.termsAndConditions,
    ),
    ProfileContentModel(
      title: 'बारम्बार सोधिने प्रश्नहरू',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.question_answer_rounded,
      routeName: RouteName.faq,
    ),
    ProfileContentModel(
      title: 'सपोर्ट',
      asset: AssetSource.defaultAssetsSource.documentSvg,
      icon: Icons.support_agent,
      routeName: RouteName.support,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          'हाम्रो बारेमा',
          textType: TextTypeConstants.title,
        ),
        5.verticalSpace,
        ListViewWidget(
            items: list,
            itemBuilder: (item, index) {
              return ProfileContentItemWidget(
                icon: item.icon,
                asset: item.asset,
                title: item.title,
                onTap: () {
                  if (item.routeName != null) {
                    getIt<NavigationService>().pushNamed(
                      item.routeName!,
                    );
                  }
                },
              );
            }),
      ],
    );
  }
}
