import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_detail_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/news_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/suggestion_detail_screen.dart';
import 'package:gas_flutter/feature/notification/constant/notification_constants.dart';
import 'package:gas_flutter/feature/notification/domain/notification_push_redirection_dao.dart';

class NotificationRedirectionService {
  void handleNotificationClick({required String payload}) {
    final NotificationPushRedirectionDao dao =
        NotificationPushRedirectionDao.fromJson(json.decode(payload));
    _handleActionType(dao);
  }

  void _handleActionType(NotificationPushRedirectionDao dao) {
    if (dao.actionType == NotificationConstants.redirectToUrl &&
        _isExternalUrl(dao.actionValue)) {
      _navigateToExternalBrowser(dao);
    } else {
      SchedulerBinding.instance.addPostFrameCallback((duration) async {
        _navigateToPage(dao);
      });
    }
  }

  bool _isExternalUrl(String? url) {
    return url != null && (url.contains("http") || url.contains("https"));
  }

  void _navigateToExternalBrowser(NotificationPushRedirectionDao dao) {
    if (_isExternalUrl(dao.actionValue)) {
      // locator<NavigationService>().navigateTo(
      //   Routes,
      //   arguments: {
      //     'title': "",
      //     'url': dao.actionValue,
      //     'isVideo': true,
      //     'isTokenRequired': dao.isTokenRequired,
      //   },
      // );
    }
  }

  void _navigateToPage(NotificationPushRedirectionDao dao) {
    // replace this with switch case
    switch (dao.actionValue) {
      case NotificationPageNavigatorKey.complaintDetailPage:
        if (dao.id != null && dao.id!.isNotEmpty) {
          getIt<NavigationService>().pushNamed(
            RouteName.gunasoDetailScreen,
            arguments: GunasoDetailScreenArg(id: dao.id, name: dao.title ?? ''),
          );
        }
      case NotificationPageNavigatorKey.emergencyAlertPage:
        if (dao.id != null && (dao.id?.isNotEmpty ?? false)) {
          getIt<NavigationService>().pushNamed(
            RouteName.emergencyAlertDetailScreen,
            arguments: EmergencyAlertDetailScreenArg(
                id: dao.id!, name: dao.title ?? ''),
          );
        }

      case NotificationPageNavigatorKey.suggestionPage:
        if (dao.id != null && (dao.id?.isNotEmpty ?? false)) {
          getIt<NavigationService>().pushNamed(
            RouteName.suggestionDetailScreen,
            arguments: SuggestionDetailScreenArg(
                id: int.parse(dao.id ?? '0'),
                suggestionTopicName: dao.title ?? ''),
          );
        }

      case NotificationPageNavigatorKey.planningPage:
        if (dao.id != null && (dao.id?.isNotEmpty ?? false)) {
          getIt<NavigationService>().pushNamed(
            RouteName.planningDetailScreen,
            arguments: PlanningDetailScreenArgs(
                id: int.parse(dao.id ?? '0'), planningName: dao.title ?? ''),
          );
        }

      case NotificationPageNavigatorKey.articlePage:
        if (dao.id != null && (dao.id?.isNotEmpty ?? false)) {
          getIt<NavigationService>().pushNamed(
            RouteName.newsDetailScreen,
            arguments: NewsDetailScreenArg(
              id: int.parse(dao.id ?? '0'),
              name: dao.title ?? '',
            ),
          );
        }
        break;
      default:
    }
  }
}
