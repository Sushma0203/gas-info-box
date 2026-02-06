import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/profile/domain/dao/faq_dao.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/faq_list_cubit.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  @override
  void initState() {
    context.read<FaqListCubit>().fetchFaqList(isRefresh: true);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'FAQ',
      ),
      body: BlocBuilder<FaqListCubit, AbsPaginationState<List<FaqDao>>>(
        builder: (context, state) {
          return AbsPaginationView(
            absNormalStatus: state.absNormalStatus,
            data: state.data ?? [],
            onTapToRefresh: () {
              context.read<FaqListCubit>().fetchFaqList(isRefresh: true);
            },
            onLoadMore: () {
              context.read<FaqListCubit>().fetchFaqList();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.data?.length,
              itemBuilder: (context, index) {
                final FaqDao faq = state.data?[index] ?? FaqDao();
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 1),
                      ),
                    ],
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Accent Color Strip
                        // Container(
                        //   width: 6,
                        //   color: Colors.blueAccent,
                        // ),
                        Expanded(
                          child: ExpansionTile(
                            tilePadding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 4.h),
                            childrenPadding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 4.h)
                                .copyWith(bottom: 8.h),
                            title: TextWidget(
                              (isEnglish
                                      ? faq.questionEn ?? faq.questionNp
                                      : faq.questionNp ?? faq.questionEn) ??
                                  '',
                              textType: TextTypeConstants.custom,
                              textOptions: TextOptions(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            children: [
                              TextWidget(
                                (isEnglish
                                        ? faq.answerEn ?? faq.answerNp
                                        : faq.answerNp ?? faq.answerEn) ??
                                    '',
                                textType: TextTypeConstants.custom,
                                textOptions: TextOptions(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
