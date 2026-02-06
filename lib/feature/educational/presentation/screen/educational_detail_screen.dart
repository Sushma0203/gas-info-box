import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/educational/domain/educational_model.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';

class EducationalDetailsScreen extends StatelessWidget {
  final EducationalModel model;

  const EducationalDetailsScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: isEnglish
            ? (model.name ?? "Educational Institution")
            : (model.nameNe ?? model.name ?? "शैक्षिक संस्था"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 220.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24.r),
                      bottomRight: Radius.circular(24.r),
                    ),
                    image: model.imagePath != null
                        ? DecorationImage(
                            image: NetworkImage(model.imagePath!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: model.imagePath == null
                      ? Center(
                          child: Icon(
                            Icons.school,
                            size: 60.sp,
                            color: Colors.grey.shade600,
                          ),
                        )
                      : null,
                ),
                if (model.imagePath != null)
                  Container(
                    width: double.infinity,
                    height: 220.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24.r),
                        bottomRight: Radius.circular(24.r),
                      ),
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.2), Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 16.h),

            /// TITLE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                isEnglish
                    ? (model.name ?? "")
                    : (model.nameNe ?? model.name ?? ""),
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            SizedBox(height: 16.h),

            /// INFO CARDS
            _infoCard(
              icon: Icons.person,
              title: isEnglish ? "Head" : "प्रधानाध्यापक",
              value: isEnglish
                  ? (model.headName ?? "")
                  : (model.headNameNe ?? model.headName ?? ""),
            ),
            _infoCard(
              icon: Icons.location_on,
              title: isEnglish ? "Address" : "ठेगाना",
              value: model.address ?? "-",
            ),
            _infoCard(
              icon: Icons.phone,
              title: isEnglish ? "Phone" : "फोन",
              value: model.phone ?? model.mobile ?? "-",
            ),
            _infoCard(
              icon: Icons.email_outlined,
              title: "Email",
              value: model.email ?? "-",
            ),

            /// INTRODUCTION
            if (model.introduction != null &&
                model.introduction!.trim().isNotEmpty)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEnglish ? "Introduction" : "परिचय",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      model.introduction!,
                      style: TextStyle(
                        fontSize: 15.sp,
                        height: 1.5,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
              ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  /// Reusable Info Card with Icon
  Widget _infoCard(
      {required IconData icon, required String title, required String value}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Colors.green, size: 22.sp),
              12.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
