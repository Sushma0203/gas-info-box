import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

// ignore: must_be_immutable
class SearchTextFieldWidget extends StatefulWidget {
  final Function(String val)? onChanged;
  final Function(String?)? onFieldSubmitted;
  final Function(String?)? onSaved;
  final Function(String?)? onSearchCleared;
  final String? hintText;
  final TextEditingController? textEditingController;
  final EdgeInsets? contentPadding;
  String? initialVal;
  final FocusNode? focusNode;
  final VoidCallback? onTapToTextField;
  final bool showCursor;

  SearchTextFieldWidget({
    super.key,
    this.onChanged,
    this.onFieldSubmitted,
    this.onSaved,
    this.onSearchCleared,
    this.hintText,
    this.textEditingController,
    this.contentPadding,
    this.initialVal,
    this.focusNode,
    this.onTapToTextField,
    this.showCursor = true,
  });

  @override
  State<SearchTextFieldWidget> createState() => _SearchTextFieldWidgetState();
}

class _SearchTextFieldWidgetState extends State<SearchTextFieldWidget> {
  final ValueNotifier<String> _searchQuery = ValueNotifier<String>('');

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
        valueListenable: _searchQuery,
        builder: (BuildContext context, String search, _) {
          return TextFieldWidget(
            showCursor: widget.showCursor,
            onTap: widget.onTapToTextField,
            focusNode: widget.focusNode,
            initialValue: widget.initialVal,
            textInputAction: TextInputAction.done,
            onSaved: widget.onSaved,
            onFieldSubmitted: widget.onFieldSubmitted,
            controller: widget.textEditingController,
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.search,
                size: 26.sp,
                color: getColorByTheme(
                  context: context,
                  colorClass: AppColors.svgIconColor,
                ),
              ),
              hintText: widget.hintText ?? 'Search...',
              contentPadding: widget.contentPadding ??
                  EdgeInsets.symmetric(vertical: 0.h, horizontal: 10.w),
              isDense: true,
              suffixIcon: ValueListenableBuilder<String?>(
                  valueListenable: _searchQuery,
                  builder: (_, String? searchQuery, __) {
                    bool isSearchQueryNotEmpty =
                        searchQuery != null && searchQuery.isNotEmpty;
                    return IconButton(
                      onPressed: () {
                        widget.textEditingController?.clear();
                        _searchQuery.value = '';
                        if (widget.onSearchCleared != null) {
                          widget.onSearchCleared!(searchQuery);
                        }
                      },
                      icon: Icon(
                        isSearchQueryNotEmpty ? Icons.clear : Icons.search,
                        size: 28.w,
                        color: getColorByTheme(
                          context: context,
                          colorClass: isSearchQueryNotEmpty
                              ? AppColors.errorColor
                              : AppColors.greyColor,
                        ),
                      ),
                    ).visible(search.isNotEmpty &&
                        (widget.textEditingController?.text.isNotEmpty ??
                            false));
                  }),
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
                borderSide: BorderSide(
                  width: 0.1,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  width: 0.4,
                ),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 0.3),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
            ),
            onChanged: (String? val) {
              _searchQuery.value = val ?? '';
              if (widget.onChanged != null) {
                widget.onChanged!(val ?? '');
              }
            },
          );
        });
  }
}
