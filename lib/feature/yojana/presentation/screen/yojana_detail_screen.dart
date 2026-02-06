import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/yojana/domain/yojana_detail_model.dart';
import 'package:gas_flutter/feature/yojana/presentation/cubit/yojana_detail_cubit.dart';
import 'package:gas_flutter/feature/yojana/presentation/screen/photo_view_screen.dart';

class YojanaDetailScreenArg {
  final String? id;
  const YojanaDetailScreenArg(this.id);
}

class YojanaDetailScreen extends StatefulWidget {
  final YojanaDetailScreenArg arg;
  // final YojanaModel arg;
  const YojanaDetailScreen({super.key, required this.arg});

  @override
  State<YojanaDetailScreen> createState() => _YojanaDetailScreenState();
}

class _YojanaDetailScreenState extends State<YojanaDetailScreen> {
  @override
  void initState() {
    fetchDetails();
    super.initState();
  }

  void fetchDetails() {
    context.read<YojanaDetailCubit>().fetchDetails(
          id: widget.arg.id.toString(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: "योजना प्रगति विवरण"),
      body: BlocBuilder<YojanaDetailCubit, AbsNormalState<YojanaDetailModel>>(
        builder: (context, state) {
          // final YojanaDetailModel yojanaInfo = state.data ?? YojanaDetailModel();
          // print(state.data);
          // print(yojanaInfo.id);
        final YojanaDetailModel? yojanaInfo = state.data;

          return AbsNormalView(
            onTapToRefresh: fetchDetails,
            absNormalStatus: state.absNormalStatus,
            child: _Body(data: yojanaInfo),
          );
        },
      ),
    );
  }
 
}

class _Body extends StatelessWidget {
  final YojanaDetailModel? data;
  const _Body({this.data});

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return const NoDataWidget(message: 'डाटा उपलब्ध छैन');
    }

    final photos = data!.photos
            ?.where((e) => e.isNotEmpty && !e.contains('[]'))
            .toList() ??
        [];

    final oldPhotos = data!.oldPhotos
            ?.where((e) => e.isNotEmpty && !e.contains('[]'))
            .toList() ??
        [];

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerCard(),
          16.verticalSpace,
          _beforeAfterSection(
              beforeImages: oldPhotos,
              afterImages: photos,
            ),
          20.verticalSpace,

          _basicInfoCard(),
          16.verticalSpace,
          _yojanaDetails(),
          20.verticalSpace,
          // _photoSection('नयाँ फोटोहरू', photos),
          // 20.verticalSpace,
          // _photoSection('पुराना फोटोहरू', oldPhotos),
          if ((data!.remarks ?? '').isNotEmpty) ...[
            20.verticalSpace,
            _remarksCard(),
          ],
        ],
      ),
    );
  }

  /// ================= HEADER =================
  Widget _headerCard() {
  return CardContainerWidget(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          data!.yojanaName ?? '-',
        ),
        10.verticalSpace,
        Wrap(
          spacing: 8,
          children: [
            _chip(data!.yojanaType ?? '-'),
            _chip('वार्ड ${data!.wardNo ?? '-'}'),
          ],
        ),
      ],
    ),
  );
}

Widget _kvWithIcon(IconData icon, String label, String? value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: Colors.green,
        ),
        10.horizontalSpace,
        Expanded(
          child: KeyValuePairWidget(
            label: label,
            value: value ?? '-',
          ),
        ),
      ],
    ),
  );
}

  /// ================= BASIC INFO =================
Widget _basicInfoCard() {
  return CardContainerWidget(
    child: Column(
      children: [
        _sectionTitle('योजना विवरण'),
        _kvWithIcon(Icons.confirmation_number, 'योजना कोड', data!.yojanaCode),
        _kvWithIcon(
          Icons.calendar_month,
          'आर्थिक वर्ष',
          data!.fiscalYear ?? '-',
        ),
        _kvWithIcon(
          Icons.account_balance_wallet,
          'बजेट',
          data!.budget != null ? 'रु. ${data!.budget}' : '-',
        ),
        _kvWithIcon(Icons.play_circle, 'सुरु मिति', data!.startDate),
        _kvWithIcon(Icons.stop_circle, 'समाप्त मिति', data!.endDate),
      ],
    ),
  );
}
  /// ================= DESCRIPTION =================
  Widget _yojanaDetails() {
    return CardContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('योजना विवरण'),
          8.verticalSpace,
          // HtmlWidget(data!.yojanaDescription!)
          HtmlWidget(
            data!.yojanaDescription?.isNotEmpty == true
                ? data!.yojanaDescription!
                : '<p>विवरण उपलब्ध छैन</p>',
          )

        ],
      ),
    );
  }

  /// ================= PHOTOS =================
  Widget _photoSection(String title, List<String> images) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(title),
        8.verticalSpace,
        images.isEmpty
            ? const NoDataWidget(message: 'फोटो उपलब्ध छैन')
            : _imageGrid(images),
      ],
    );
  }

  /// ================= REMARKS =================
  Widget _remarksCard() {
    return CardContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('कैफियत'),
          8.verticalSpace,
          TextWidget(data!.remarks ?? '-'),
        ],
      ),
    );
  }

  /// ================= COMMON =================
Widget _sectionTitle(String title, {IconData? icon}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        if (icon != null) ...[
          Icon(icon, color: Colors.green),
          8.horizontalSpace,
        ],
        TextWidget(title),
      ],
    ),
  );
}


  Widget _kv(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: KeyValuePairWidget(
        label: label,
        value: value ?? '-',
      ),
    );
  }

Widget _chip(String text, {IconData? icon}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: Colors.green.withOpacity(0.12),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.green.withOpacity(0.3)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 14, color: Colors.green),
          6.horizontalSpace,
        ],
        TextWidget(text),
      ],
    ),
  );
}

Widget _beforeAfterSection({
  required List<String> beforeImages,
  required List<String> afterImages,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle('कार्य प्रगति (Before / After)', icon: Icons.compare),
      12.verticalSpace,

      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// BEFORE
          Expanded(
            child: _photoCard(
              title: 'पहिले',
              icon: Icons.history,
              images: beforeImages,
              color: Colors.orange,
            ),
          ),

          12.horizontalSpace,

          /// AFTER
          Expanded(
            child: _photoCard(
              title: 'पछि',
              icon: Icons.new_releases,
              images: afterImages,
              color: Colors.green,
            ),
          ),
        ],
      ),
    ],
  );
}

}

Widget _photoCard({
  required String title,
  required IconData icon,
  required List<String> images,
  required Color color,
}) {
  return CardContainerWidget(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color),
            6.horizontalSpace,
            TextWidget(title),
          ],
        ),
        8.verticalSpace,

        images.isEmpty
            ? Column(
                children: const [
                  SizedBox(height: 24),
                  Icon(Icons.photo, color: Colors.grey),
                  SizedBox(height: 8),
                  TextWidget('फोटो उपलब्ध छैन'),
                ],
              )
            : _imageGrid(images),
      ],
    ),
  );
}

extension on HtmlWidget {
  get isEmpty => null;
}
Widget _imageGrid(List<String> images) {
  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
    ),
    itemCount: images.length,
    itemBuilder: (context, index) {
      final img = images[index];
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PhotoViewerScreen(
                images: images,
                initialIndex: index,
              ),
            ),
          );
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            img,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.image_not_supported),
          ),
        ),
      );
    },
  );
}

// Widget _imageGrid(List<String> images) {
//   return GridView.builder(
//     shrinkWrap: true,
//     physics: const NeverScrollableScrollPhysics(),
//     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//       crossAxisCount: 3,
//       crossAxisSpacing: 8,
//       mainAxisSpacing: 8,
//       childAspectRatio: 1,
//     ),
//     itemCount: images.length,
//     itemBuilder: (context, index) {
//       final img = images[index];
//       return ClipRRect(
//         borderRadius: BorderRadius.circular(10),
//         child: Container(
//           color: Colors.grey.shade200,
//           child: Image.network(
//             img,
//             fit: BoxFit.cover,
//             errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported),
//           ),
//         ),
//       );
//     },
//   );
// }

class NoDataWidget extends StatelessWidget {
  final String message;
  const NoDataWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.info_outline, size: 32, color: Colors.grey),
        8.verticalSpace,
        TextWidget(message),
      ],
    );
  }
}

