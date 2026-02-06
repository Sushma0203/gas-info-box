import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/language_cubit.dart';
import 'package:gas_flutter/core/theme/theme_cubit.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_status_tabbar_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_login_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_signup_cubit.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/cubit/tabbar_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_list_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_services_list_cubit.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/filter_sifaris/filter_sifaris_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifaris_info/sifarish_info_bloc.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alerts_list_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/my_emergency_list_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_types_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_service_detail_tabbar_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_ward_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_article_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_notice_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/news_story_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/public_service_summary_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/rules_and_regulation_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/slider_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/alert_progress_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/palika_info_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_progress_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/program_level_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/save_news_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/service_area_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/sugestion_progress_status_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_topic_list_cubit.dart';
import 'package:gas_flutter/feature/notification/link_device/presentation/setup_fcm/setup_fcm_cubit.dart';
import 'package:gas_flutter/feature/notification/presentation/cubit/my_notification_cubit.dart';
import 'package:gas_flutter/feature/notification/presentation/cubit/notification_tab_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourise_category_tabbar_widget.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourist_list_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourist_category_list_cubit.dart';
import 'package:provider/single_child_widget.dart';

interface class HomeBlocProvider {
  List<SingleChildWidget> get homeProvider => <SingleChildWidget>[
        BlocProvider<ImageSliderCubit>.value(
          value: getIt<ImageSliderCubit>(),
        ),
        BlocProvider<HomeArticleListCubit>.value(
          value: getIt<HomeArticleListCubit>(),
        ),

        BlocProvider<NewsStoryCubit>.value(
          value: getIt<NewsStoryCubit>(),
        ),

        BlocProvider<HomeNoticeListCubit>.value(
          value: getIt<HomeNoticeListCubit>(),
        ),
        BlocProvider<PalikaInfoCubit>.value(
          value: getIt<PalikaInfoCubit>(),
        ),
        BlocProvider<PalikaInfoCubit>.value(
          value: getIt<PalikaInfoCubit>(),
        ),
        BlocProvider<SuggestionProgress>.value(
          value: getIt<SuggestionProgress>(),
        ),
        BlocProvider<PublicServiceSummaryCubit>.value(
          value: getIt<PublicServiceSummaryCubit>(),
        ),

        BlocProvider<PlanningProgressListCubit>.value(
          value: getIt<PlanningProgressListCubit>(),
        ),

        BlocProvider(
          create: (context) => RepresentativeListCubit(),
        ),

        /// used for storing media
        BlocProvider(
          create: (context) => MediaStoreCubit(),
        ),

        BlocProvider<ProgramLevelListCubit>.value(
          value: getIt<ProgramLevelListCubit>(),
        ),

        BlocProvider<ServiceAreaListCubit>.value(
          value: getIt<ServiceAreaListCubit>(),
        ),

        BlocProvider<SuggestionTopicListCubit>.value(
          value: getIt<SuggestionTopicListCubit>(),
        ),

        BlocProvider<PlanningListCubit>.value(
          value: getIt<PlanningListCubit>(),
        ),
        BlocProvider<SuggestionListCubit>.value(
          value: getIt<SuggestionListCubit>(),
        ),
        BlocProvider(
          create: (context) => DoitWardCubit(),
        ),
      ];
}

interface class SifarishBlocProvider {
  List<SingleChildWidget> get blocProvider => <SingleChildWidget>[
        BlocProvider<FilterSifarisBloc>.value(
          value: getIt<FilterSifarisBloc>(),
        ),
        BlocProvider<SifarishInfoBloc>.value(
          value: getIt<SifarishInfoBloc>(),
        ),
      ];
}

interface class TouristBlocProvider {
  List<SingleChildWidget> get blocProvider => <SingleChildWidget>[
        BlocProvider<TouristCategoryListCubit>.value(
          value: getIt<TouristCategoryListCubit>(),
        ),
        BlocProvider<TouristListCubit>.value(
          value: getIt<TouristListCubit>(),
        ),
        BlocProvider<TouriseCategoryTabbarCubit>.value(
          value: getIt<TouriseCategoryTabbarCubit>(),
        ),
      ];
}

interface class ChatBlocProvider {
  List<SingleChildWidget> get blocProvider => <SingleChildWidget>[
        BlocProvider<GetAllConversationBloc>.value(
          value: getIt<GetAllConversationBloc>(),
        ),
      ];
}

interface class NotificationBlocProvider {
  List<SingleChildWidget> get blocProvider => <SingleChildWidget>[
        BlocProvider<NotificationTabCubit>.value(
          value: getIt<NotificationTabCubit>(),
        ),
        BlocProvider<MyNotificationCubit>.value(
          value: getIt<MyNotificationCubit>(),
        ),
      ];
}

interface class AuthBlocProvider {
  List<SingleChildWidget> get authProvider => <SingleChildWidget>[
        BlocProvider<AuthLoginCubit>.value(
          value: getIt<AuthLoginCubit>(),
        ),
        BlocProvider<AuthSignUpCubit>.value(
          value: getIt<AuthSignUpCubit>(),
        ),
        BlocProvider<MyProfileCubit>.value(
          value: getIt<MyProfileCubit>(),
        ),
        BlocProvider<SetupFcmCubit>.value(
          value: getIt<SetupFcmCubit>(),
        ),
      ];
}

interface class EmergencyAlertBlocProvider {
  List<SingleChildWidget> get blocProvider => <SingleChildWidget>[
        BlocProvider<EmergencyAlertListCubit>.value(
          value: getIt<EmergencyAlertListCubit>(),
        ),
        BlocProvider<MyEmergencyListCubit>.value(
          value: getIt<MyEmergencyListCubit>(),
        ),
        BlocProvider<AlertProgressListCubit>.value(
          value: getIt<AlertProgressListCubit>(),
        ),
        BlocProvider<SaveNewsCubit>.value(
          value: getIt<SaveNewsCubit>(),
        ),
      ];
}

interface class HealthBlocProvider {
  List<SingleChildWidget> get healthProvider => <SingleChildWidget>[
        BlocProvider<HealthCareListCubit>.value(
          value: getIt<HealthCareListCubit>(),
        ),
        BlocProvider<HealthServiceDetailTabbarCubit>.value(
          value: getIt<HealthServiceDetailTabbarCubit>(),
        ),
      ];
}

interface class DeparmentBlocProvider {
  List<SingleChildWidget> get deparmentProviders => <SingleChildWidget>[
        BlocProvider<DeparmentListCubit>.value(
          value: getIt<DeparmentListCubit>(),
        ),
        BlocProvider<DeparmentServicesListCubit>.value(
          value: getIt<DeparmentServicesListCubit>(),
        ),
      ];
}

// Gunaso

interface class GunasoBlocProvider {
  List<SingleChildWidget> get blocProvider => <SingleChildWidget>[
        BlocProvider<GunasoListCubit>.value(
          value: getIt<GunasoListCubit>(),
        ),
        BlocProvider<GunasoTypesListCubit>.value(
          value: getIt<GunasoTypesListCubit>(),
        ),
        BlocProvider<GunasoStatusTabbarCubit>.value(
          value: getIt<GunasoStatusTabbarCubit>(),
        ),
      ];
}

interface class IGlobalBlocProvider {
  List<SingleChildWidget> get globalBlocProvider => <SingleChildWidget>[
        BlocProvider<ThemeCubit>.value(
          value: getIt<ThemeCubit>(),
        ),
        BlocProvider<LanguageCubit>.value(
          value: getIt<LanguageCubit>(),
        ),
        BlocProvider<TabbarCubit>.value(
          value: getIt<TabbarCubit>(),
        ),

        // BlocProvider<InternetCubit>.value(
        //   value: getIt<InternetCubit>(),
        // ),
        // BlocProvider<LoginFormCubit>.value(
        //   value: getIt<LoginFormCubit>(),
        // ),
        // BlocProvider<MyProfileCubit>.value(
        //   value: getIt<MyProfileCubit>(),
        // ),
        BlocProvider<BottomNavCubit>.value(
          value: getIt<BottomNavCubit>(),
        ),
        // BlocProvider<ImageLibraryCubit>.value(
        //   value: getIt<ImageLibraryCubit>(),
        // ),

        ...HomeBlocProvider().homeProvider,
        ...AuthBlocProvider().authProvider,
        ...DeparmentBlocProvider().deparmentProviders,
        ...HealthBlocProvider().healthProvider,
        ...EmergencyAlertBlocProvider().blocProvider,
        ...TouristBlocProvider().blocProvider,

        ...NotificationBlocProvider().blocProvider,

        ...GunasoBlocProvider().blocProvider,

        ...ChatBlocProvider().blocProvider,
        ...SifarishBlocProvider().blocProvider,
      ];
}

class GlobalBlocProvider extends IGlobalBlocProvider {}
