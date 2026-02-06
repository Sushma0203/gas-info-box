import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

// ignore: must_be_immutable
class CustomSlidableTile extends StatelessWidget {
  CustomSlidableTile({
    Key? key,
    required this.child,
    required this.actionWidget,
    this.enabled = true,
    this.groupTag,
    this.onTap,
    this.onLongPress,
    this.onTapDown,
    this.isToEnableOnTap = true,
    this.extendRatio = 0.25,
  }) : super(key: key);

  Widget child;
  List<Widget> actionWidget;
  bool enabled;
  Object? groupTag;
  VoidCallback? onTap;
  VoidCallback? onLongPress;
  Function(TapDownDetails)? onTapDown;
  bool isToEnableOnTap;

  double extendRatio;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: key,
      closeOnScroll: true,
      enabled: enabled,
      groupTag: groupTag,
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: ((actionWidget.length - 1) * 10) / 100 + extendRatio,
        children: actionWidget,
      ),
      child: Builder(builder: (context) {
        return InkWell(
          onTap: isToEnableOnTap
              ? () {
                  final isClosed = Slidable.of(context)!.actionPaneType.value ==
                      ActionPaneType.none;
                  if (!isClosed) {
                    Slidable.of(context)!.close();
                  } else {
                    if (onTap != null) onTap!();
                  }
                }
              : null,
          onLongPress: onLongPress,
          onTapDown: onTapDown,
          child: child,
        );
      }),
    );
  }
}

class MoreButton extends StatelessWidget {
  final Color? iconColor;

  MoreButton({
    Key? key,
    this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      // color: Theme.of(context).brightness == Brightness.dark
      //     ? AppColors.darkBodyColor
      //     : AppColors.lightBodyColor,
      padding: EdgeInsets.zero,
      alignment: Alignment.centerRight,
      icon: Icon(
        Icons.more_vert,
        color: iconColor ?? AppColors.blackColor.lightModeColor,
      ),
      constraints: BoxConstraints(),
      splashRadius: 15.r,
      onPressed: () {
        final isClosed =
            Slidable.of(context)!.actionPaneType.value == ActionPaneType.none;

        if (isClosed) {
          Slidable.of(context)!.openEndActionPane();
        } else {
          Slidable.of(context)!.close();
        }
      },
    );
  }
}
