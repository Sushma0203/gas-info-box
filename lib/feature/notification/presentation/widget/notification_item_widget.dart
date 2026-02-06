import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/utils/datetime_utils.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_emergency_detail_screen.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/news_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_list_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/suggestion_detail_screen.dart';
import 'package:gas_flutter/feature/notification/domain/notification_model.dart';
import 'package:gas_flutter/feature/notification/presentation/cubit/my_notification_cubit.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationItemWidget extends StatelessWidget {
  final NotificationModel notification;

  const NotificationItemWidget({Key? key, required this.notification})
      : super(key: key);

  IconData _getIcon(String? type) {
    switch (type?.toLowerCase()) {
      case 'push':
        return Icons.notifications_active_outlined;
      case 'info':
        return Icons.info_outline_rounded;
      case 'alert':
        return Icons.warning_amber_outlined;
      case 'message':
        return Icons.chat_bubble_outline;
      default:
        return Icons.notifications_none_outlined;
    }
  }

  Color _getAccentColor(String? type, bool isUnread) {
    if (isUnread) return AppColors.primaryColor.lightModeColor;
    switch (type?.toLowerCase()) {
      case 'push':
        return Colors.deepOrangeAccent;
      case 'info':
        return Colors.blueAccent;
      case 'alert':
        return Colors.redAccent;
      case 'message':
        return Colors.green;
      default:
        return AppColors.greyColor.lightModeColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUnread = notification.isUnread ?? false;
    final icon = _getIcon(notification.type);
    final accentColor = _getAccentColor(notification.type, isUnread);
    final title = isEnglish
        ? notification.title ?? notification.titleNe ?? ''
        : notification.titleNe ?? '';
    final time = notification.time ?? '';
    final createdAt = notification.createdAt ?? '';

    return Dismissible(
      key: ValueKey(notification.title),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Colors.redAccent,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        // implement your logic to delete here
        print("Dismissed notification id: ${notification.title}");
      },
      child: InkWell(
        onTap: () {
          getIt<MyNotificationCubit>()
              .setNotificationSeen(notificationId: notification.id ?? -1);
          if (notification.notifyUrl != null) {
            final uri = Uri.tryParse(notification.notifyUrl ?? '');
            final segments = uri?.pathSegments ?? [];

            if (segments.contains('complaint-detail')) {
              final idIndex = segments.indexOf('complaint-detail');
              if (idIndex != -1 && segments.length > idIndex + 1) {
                final complaintId = segments[idIndex + 1];

                getIt<NavigationService>().pushNamed(
                  RouteName.adminGunasoDetailScreen,
                  arguments: AdminGunasoDetailScreenArg(
                    id: complaintId,
                    name: notification.title,
                  ),
                );
              }
            } else if (segments.contains('emergency-alert')) {
              final idIndex = segments.indexOf('emergency-alert');
              if (idIndex != -1 && segments.length > idIndex + 1) {
                final emergencyId = segments[idIndex + 1];
                getIt<NavigationService>().pushNamed(
                  RouteName.emergencyAlertDetailScreen,
                  arguments: EmergencyAlertDetailScreenArg(
                    id: emergencyId,
                    name: notification.title ?? '',
                  ),
                );
              }
            } else if (segments.contains('suggestionlist')) {
              final idIndex = segments.indexOf('suggestionlist');
              if (idIndex != -1 && segments.length > idIndex + 1) {
                final suggestionId = segments[idIndex + 1];
                getIt<NavigationService>().pushNamed(
                  RouteName.suggestionDetailScreen,
                  arguments: SuggestionDetailScreenArg(
                    id: int.tryParse(suggestionId) ?? 0,
                    suggestionTopicName: notification.title ?? '',
                  ),
                );
              }
            } else if (segments.contains('planninglist')) {
              final idIndex = segments.indexOf('planninglist');
              if (idIndex != -1 && segments.length > idIndex + 1) {
                final planId = segments[idIndex + 1];
                getIt<NavigationService>().pushNamed(
                  RouteName.planningDetailScreen,
                  arguments: PlanningDetailScreenArgs(
                    id: int.tryParse(planId) ?? 0,
                    planningName: notification.title ?? '',
                  ),
                );
              }
            } else if (segments.contains('article')) {
              final idIndex = segments.indexOf('article');
              if (idIndex != -1 && segments.length > idIndex + 1) {
                final planId = segments[idIndex + 1];
                getIt<NavigationService>().pushNamed(
                  RouteName.newsDetailScreen,
                  arguments: NewsDetailScreenArg(
                    id: int.tryParse(planId) ?? 0,
                    name: notification.title ?? '',
                  ),
                );
              }
            } else {
              return null;
            }
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isUnread ? accentColor.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: accentColor.withOpacity(0.1),
                    child: Icon(icon, color: accentColor, size: 20),
                  ),
                  if (isUnread)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight:
                            isUnread ? FontWeight.w600 : FontWeight.normal,
                        fontSize: 15,
                      ),
                    ),
                    if ((notification.description ?? '').isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          notification.description!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13, color: Colors.grey.shade600),
                        ),
                      ),
                    5.verticalSpace,
                    TextWidget(
                        // DateTimeUtils.chatTime(createdAt ?? ''),
                        timeago.format(DateTime.parse(createdAt!))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Map<String, List<NotificationModel>> groupByDate(
    List<NotificationModel> notifications) {
  Map<String, List<NotificationModel>> grouped = {};

  for (var n in notifications) {
    DateTime date = DateTime.tryParse(n.createdAt ?? '') ?? DateTime.now();
    String label = "${date.day}/${date.month}/${date.year}";
    grouped.putIfAbsent(label, () => []).add(n);
  }

  return grouped;
}

// class NotificationItemWidget extends StatelessWidget {
//   final NotificationModel notification;

//   const NotificationItemWidget({
//     Key? key,
//     required this.notification,
//   }) : super(key: key);

//   IconData _getIcon(String? type) {
//     switch (type?.toLowerCase()) {
//       case 'push':
//         return Icons.notifications_active_outlined;
//       case 'info':
//         return Icons.info_outline_rounded;
//       case 'alert':
//         return Icons.warning_amber_outlined;
//       case 'message':
//         return Icons.chat_bubble_outline;
//       default:
//         return Icons.notifications_none_outlined;
//     }
//   }

//   Color _getAccentColor(String? type, bool isUnread) {
//     if (isUnread) return AppColors.primaryColor.lightModeColor;
//     switch (type?.toLowerCase()) {
//       case 'push':
//         return Colors.deepOrangeAccent;
//       case 'info':
//         return Colors.blueAccent;
//       case 'alert':
//         return Colors.redAccent;
//       case 'message':
//         return Colors.green;
//       default:
//         return AppColors.greyColor.lightModeColor;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isUnread = notification.isUnread ?? false;
//     final icon = _getIcon(notification.type);
//     final accentColor = _getAccentColor(notification.type, isUnread);
//     final title = isEnglish
//         ? notification.title ?? notification.titleNe ?? ''
//         : notification.titleNe ?? '';
//     final time = notification.time ?? '';

//     return InkWell(
//       onTap: () {
//         if (notification.notifyUrl != null) {
//           print("Opening URL: ${notification.notifyUrl}");
//         }
//       },
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//         decoration: BoxDecoration(
//           color: isUnread
//               ? accentColor.withOpacity(0.05)
//               : Theme.of(context).cardColor,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color:
//                 isUnread ? accentColor.withOpacity(0.2) : Colors.grey.shade200,
//           ),
//         ),
//         child: Row(
//           children: [
//             CircleAvatar(
//               backgroundColor: accentColor.withOpacity(0.15),
//               radius: 22,
//               child: Icon(icon, color: accentColor, size: 20),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontWeight: isUnread ? FontWeight.w600 : FontWeight.w400,
//                       fontSize: 15,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   if ((notification.description ?? '').isNotEmpty)
//                     Padding(
//                       padding: const EdgeInsets.only(top: 4),
//                       child: Text(
//                         notification.description!,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontSize: 13,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 10),
//             Text(
//               time,
//               style: const TextStyle(
//                 fontSize: 11,
//                 color: Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
