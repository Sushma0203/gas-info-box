// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../feature/admin/feature/gunaso/presentation/cubit/gunaso_status_tabbar_cubit.dart'
    as _i677;
import '../../feature/auth/data/repo/auth_repo.dart' as _i976;
import '../../feature/auth/data/repo_impl/auth_repo_impl.dart' as _i762;
import '../../feature/auth/presentation/cubit/auth_login_cubit.dart' as _i35;
import '../../feature/auth/presentation/cubit/auth_signup_cubit.dart' as _i789;
import '../../feature/bdms/data/repo/scan_repo.dart' as _i416;
import '../../feature/bdms/data/repo/scan_repo_impl.dart' as _i782;
import '../../feature/bdms/presentation/cubit/scan_list_cubit.dart' as _i541;
import '../../feature/chat/data/repo/chat_repo.dart' as _i672;
import '../../feature/chat/data/repo/chat_repo_impl.dart' as _i12;
import '../../feature/chat/presentation/bloc/get_all_conversation_bloc.dart'
    as _i20;
import '../../feature/common/navigation_cubit.dart' as _i24;
import '../../feature/common/presentation/cubit/tabbar_cubit.dart' as _i785;
import '../../feature/department/data/deparment_repo_impl.dart' as _i450;
import '../../feature/department/data/department_repo.dart' as _i710;
import '../../feature/department/presentation/cubit/deparment_list_cubit.dart'
    as _i500;
import '../../feature/department/presentation/cubit/deparment_services_list_cubit.dart'
    as _i532;
import '../../feature/e_sifarish/bloc/filter_sifaris/filter_sifaris_bloc.dart'
    as _i281;
import '../../feature/e_sifarish/bloc/sifaris_info/sifarish_info_bloc.dart'
    as _i79;
import '../../feature/e_sifarish/bloc/sifarish_detail/sifarish_detail_bloc.dart'
    as _i707;
import '../../feature/e_sifarish/bloc/sifarish_list/sifaris_list_bloc.dart'
    as _i287;
import '../../feature/education/data/repo/education_repo.dart' as _i1017;
import '../../feature/education/data/repo/education_repo_impl.dart' as _i683;
import '../../feature/education/presentation/cubit/education_list_cubit.dart'
    as _i302;
import '../../feature/educational/data/repo/educational_repo.dart' as _i176;
import '../../feature/educational/data/repo/educational_repo_impl.dart'
    as _i118;
import '../../feature/educational/presentation/cubit/educational_list_cubit.dart'
    as _i641;
import '../../feature/emergency_alert/presentation/cubit/emergency_alerts_list_cubit.dart'
    as _i359;
import '../../feature/emergency_alert/presentation/cubit/my_emergency_list_cubit.dart'
    as _i321;
import '../../feature/gunaso/data/repo/gunaso_repo.dart' as _i189;
import '../../feature/gunaso/data/repo/gunaso_repo_impl.dart' as _i139;
import '../../feature/gunaso/presentation/cubit/gunaso_list_cubit.dart'
    as _i343;
import '../../feature/gunaso/presentation/cubit/gunaso_types_list_cubit.dart'
    as _i389;
import '../../feature/health/data/repo/health_repo.dart' as _i707;
import '../../feature/health/data/repo/health_repo_impl.dart' as _i218;
import '../../feature/health/presentation/cubit/health_care_list_cubit.dart'
    as _i858;
import '../../feature/health/presentation/cubit/health_service_detail_tabbar_cubit.dart'
    as _i470;
import '../../feature/home/data/home_repo.dart' as _i135;
import '../../feature/home/data/home_repo_impl.dart' as _i31;
import '../../feature/home/presentation/cubit/fetch_total_wards_cubit.dart'
    as _i760;
import '../../feature/home/presentation/cubit/home_article_list_cubit.dart'
    as _i1051;
import '../../feature/home/presentation/cubit/home_notice_list_cubit.dart'
    as _i795;
import '../../feature/home/presentation/cubit/news_story_cubit.dart' as _i383;
import '../../feature/home/presentation/cubit/public_service_summary_cubit.dart'
    as _i18;
import '../../feature/home/presentation/cubit/slider_cubit.dart' as _i285;
import '../../feature/info_box/data/repo/info_box_repo.dart' as _i457;
import '../../feature/info_box/data/repo/info_box_repo_impl.dart' as _i741;
import '../../feature/info_box/presentation/cubit/alert_progress_list_cubit.dart'
    as _i408;
import '../../feature/info_box/presentation/cubit/palika_info_cubit.dart'
    as _i973;
import '../../feature/info_box/presentation/cubit/planning_list_cubit.dart'
    as _i956;
import '../../feature/info_box/presentation/cubit/planning_progress_list_cubit.dart'
    as _i859;
import '../../feature/info_box/presentation/cubit/program_level_list_cubit.dart'
    as _i788;
import '../../feature/info_box/presentation/cubit/save_news_cubit.dart'
    as _i520;
import '../../feature/info_box/presentation/cubit/service_area_list_cubit.dart'
    as _i860;
import '../../feature/info_box/presentation/cubit/sugestion_progress_status_cubit.dart'
    as _i607;
import '../../feature/info_box/presentation/cubit/suggestion_list_cubit.dart'
    as _i797;
import '../../feature/info_box/presentation/cubit/suggestion_topic_list_cubit.dart'
    as _i63;
import '../../feature/notification/data/repo/notification_repo.dart' as _i371;
import '../../feature/notification/data/repo/notification_repo_impl.dart'
    as _i717;
import '../../feature/notification/link_device/data/repo/link_device_repo.dart'
    as _i652;
import '../../feature/notification/link_device/presentation/link_device/link_device_bloc.dart'
    as _i824;
import '../../feature/notification/link_device/presentation/setup_fcm/setup_fcm_cubit.dart'
    as _i944;
import '../../feature/notification/presentation/cubit/my_notification_cubit.dart'
    as _i615;
import '../../feature/notification/presentation/cubit/notification_tab_cubit.dart'
    as _i790;
import '../../feature/profile/presentation/cubit/my_profile_cubit.dart'
    as _i409;
import '../../feature/tourist_place/data/repo/tourise_repo_impl.dart' as _i672;
import '../../feature/tourist_place/data/repo/tourist_repo.dart' as _i531;
import '../../feature/tourist_place/presentation/cubit/tourise_category_tabbar_widget.dart'
    as _i124;
import '../../feature/tourist_place/presentation/cubit/tourist_category_list_cubit.dart'
    as _i764;
import '../../feature/tourist_place/presentation/cubit/tourist_list_cubit.dart'
    as _i468;
import '../../feature/yojana/data/repo/yojana_repo.dart' as _i409;
import '../../feature/yojana/data/repo/yojana_repo_impl.dart' as _i322;
import '../../feature/yojana/presentation/cubit/yojana_list_cubit.dart'
    as _i180;
import '../localization/language_cubit.dart' as _i170;
import '../network/base_api_request.dart' as _i935;
import '../network/internet/internet_cubit.dart' as _i933;
import '../routing/navigation_service.dart' as _i693;
import '../theme/theme_cubit.dart' as _i611;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.lazySingleton<_i170.LanguageCubit>(() => _i170.LanguageCubit());
    gh.lazySingleton<_i935.BaseApiRequest>(() => _i935.BaseApiRequest());
    gh.lazySingleton<_i933.InternetCubit>(() => _i933.InternetCubit());
    gh.lazySingleton<_i693.NavigationService>(() => _i693.NavigationService());
    gh.lazySingleton<_i611.ThemeCubit>(() => _i611.ThemeCubit());
    gh.lazySingleton<_i677.GunasoStatusTabbarCubit>(
        () => _i677.GunasoStatusTabbarCubit());
    gh.lazySingleton<_i35.AuthLoginCubit>(() => _i35.AuthLoginCubit());
    gh.lazySingleton<_i789.AuthSignUpCubit>(() => _i789.AuthSignUpCubit());
    gh.lazySingleton<_i541.ScanListCubit>(() => _i541.ScanListCubit());
    gh.lazySingleton<_i20.GetAllConversationBloc>(
        () => _i20.GetAllConversationBloc());
    gh.lazySingleton<_i24.BottomNavCubit>(() => _i24.BottomNavCubit());
    gh.lazySingleton<_i785.TabbarCubit>(() => _i785.TabbarCubit());
    gh.lazySingleton<_i500.DeparmentListCubit>(
        () => _i500.DeparmentListCubit());
    gh.lazySingleton<_i532.DeparmentServicesListCubit>(
        () => _i532.DeparmentServicesListCubit());
    gh.lazySingleton<_i302.EducationListCubit>(
        () => _i302.EducationListCubit());
    gh.lazySingleton<_i641.EducationalListCubit>(
        () => _i641.EducationalListCubit());
    gh.lazySingleton<_i359.EmergencyAlertListCubit>(
        () => _i359.EmergencyAlertListCubit());
    gh.lazySingleton<_i321.MyEmergencyListCubit>(
        () => _i321.MyEmergencyListCubit());
    gh.lazySingleton<_i281.FilterSifarisBloc>(() => _i281.FilterSifarisBloc());
    gh.lazySingleton<_i707.SifarishDetailBloc>(
        () => _i707.SifarishDetailBloc());
    gh.lazySingleton<_i287.SifarisListBloc>(() => _i287.SifarisListBloc());
    gh.lazySingleton<_i79.SifarishInfoBloc>(() => _i79.SifarishInfoBloc());
    gh.lazySingleton<_i343.GunasoListCubit>(() => _i343.GunasoListCubit());
    gh.lazySingleton<_i389.GunasoTypesListCubit>(
        () => _i389.GunasoTypesListCubit());
    gh.lazySingleton<_i858.HealthCareListCubit>(
        () => _i858.HealthCareListCubit());
    gh.lazySingleton<_i470.HealthServiceDetailTabbarCubit>(
        () => _i470.HealthServiceDetailTabbarCubit());
    gh.lazySingleton<_i760.ImageSliderCubit>(() => _i760.ImageSliderCubit());
    gh.lazySingleton<_i1051.HomeArticleListCubit>(
        () => _i1051.HomeArticleListCubit());
    gh.lazySingleton<_i795.HomeNoticeListCubit>(
        () => _i795.HomeNoticeListCubit());
    gh.lazySingleton<_i383.NewsStoryCubit>(() => _i383.NewsStoryCubit());
    gh.lazySingleton<_i18.PublicServiceSummaryCubit>(
        () => _i18.PublicServiceSummaryCubit());
    gh.lazySingleton<_i285.ImageSliderCubit>(() => _i285.ImageSliderCubit());
    gh.lazySingleton<_i408.AlertProgressListCubit>(
        () => _i408.AlertProgressListCubit());
    gh.lazySingleton<_i973.PalikaInfoCubit>(() => _i973.PalikaInfoCubit());
    gh.lazySingleton<_i956.PlanningListCubit>(() => _i956.PlanningListCubit());
    gh.lazySingleton<_i859.PlanningProgressListCubit>(
        () => _i859.PlanningProgressListCubit());
    gh.lazySingleton<_i788.ProgramLevelListCubit>(
        () => _i788.ProgramLevelListCubit());
    gh.lazySingleton<_i520.SaveNewsCubit>(() => _i520.SaveNewsCubit());
    gh.lazySingleton<_i860.ServiceAreaListCubit>(
        () => _i860.ServiceAreaListCubit());
    gh.lazySingleton<_i607.SuggestionProgress>(
        () => _i607.SuggestionProgress());
    gh.lazySingleton<_i797.SuggestionListCubit>(
        () => _i797.SuggestionListCubit());
    gh.lazySingleton<_i63.SuggestionTopicListCubit>(
        () => _i63.SuggestionTopicListCubit());
    gh.lazySingleton<_i824.LinkDeviceBloc>(() => _i824.LinkDeviceBloc());
    gh.lazySingleton<_i944.SetupFcmCubit>(() => _i944.SetupFcmCubit());
    gh.lazySingleton<_i615.MyNotificationCubit>(
        () => _i615.MyNotificationCubit());
    gh.lazySingleton<_i790.NotificationTabCubit>(
        () => _i790.NotificationTabCubit());
    gh.lazySingleton<_i409.MyProfileCubit>(() => _i409.MyProfileCubit());
    gh.lazySingleton<_i124.TouriseCategoryTabbarCubit>(
        () => _i124.TouriseCategoryTabbarCubit());
    gh.lazySingleton<_i764.TouristCategoryListCubit>(
        () => _i764.TouristCategoryListCubit());
    gh.lazySingleton<_i468.TouristListCubit>(() => _i468.TouristListCubit());
    gh.lazySingleton<_i180.YojanaListCubit>(() => _i180.YojanaListCubit());
    gh.lazySingleton<_i135.HomeRepo>(() => _i31.HomeRepoImpl());
    gh.lazySingleton<_i652.LinkDeviceRepo>(() => _i652.LinkDeviceRepoImpl());
    gh.lazySingleton<_i1017.EducationRepo>(() => _i683.EducationRepoImpl());
    gh.lazySingleton<_i710.DepartmentRepo>(() => _i450.DeparmentRepoImpl());
    gh.lazySingleton<_i189.GunasoRepo>(() => _i139.GunasoRepoImpl());
    gh.lazySingleton<_i416.ScanRepo>(() => _i782.ScanRepoImpl());
    gh.lazySingleton<_i707.HealthRepo>(() => _i218.HealthRepoImpl());
    gh.lazySingleton<_i176.EducationalRepository>(
        () => _i118.EducationalRepoImpl());
    gh.lazySingleton<_i371.NotificationRepo>(
        () => _i717.NotificationRepoImpl());
    gh.lazySingleton<_i672.ChatRepository>(() => _i12.ChatRepositoryImpl());
    gh.lazySingleton<_i457.InfoBoxRepo>(() => _i741.InfoBoxRepoImpl());
    gh.lazySingleton<_i409.YojanaRepo>(() => _i322.YojanaRepoImpl());
    gh.lazySingleton<_i976.AuthRepo>(() => _i762.AuthRepoImpl());
    gh.lazySingleton<_i531.TouristRepo>(() => _i672.TouriseRepoImpl());
    return this;
  }
}
