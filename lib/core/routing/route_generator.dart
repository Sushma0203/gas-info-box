import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/screen/splash_screen.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_preview_screen.dart';
import 'package:gas_flutter/core/app_template/widget/pdf_viewer_widget.dart';
import 'package:gas_flutter/core/cutom_media/custom_camera_screen.dart';
import 'package:gas_flutter/core/cutom_media/custom_image_picker.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_forward_submission_cubit.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_management_user_list_cubit.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_emergency_detail_screen.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_forward_gunaso_screen.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_gunaso_list_screen.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_forgot_pass_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_otp_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_otp_verify_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_delete_account_check_pass_screen.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_forget_password_screen.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_login_screen.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_otp_verification_screen.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_signup_screen.dart';
import 'package:gas_flutter/feature/bdms/presentation/cubit/scan_detail_cubit.dart';
import 'package:gas_flutter/feature/bdms/presentation/cubit/scan_list_cubit.dart';
import 'package:gas_flutter/feature/bdms/presentation/screen/scan_detail_screen.dart';
import 'package:gas_flutter/feature/bdms/presentation/screen/scan_list_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/screen/chat_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/screen/chat_search_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/department_detail_tabbar_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/screen/deparment_detail_screen.dart';
import 'package:gas_flutter/feature/department/presentation/screen/deparment_news_detail_screen.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_notice_detail_screen.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/apply_sifaris/apply_sifaris_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/get_house_land_info_sifarish/get_house_land_info_sifarish_cubit.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_check_payment/sifarish_check_payment_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_detail/sifarish_detail_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_form/sifarish_form_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_list/sifaris_list_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_subtype/sifarish_subtype_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_type/sifaris_type_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/cubit/sifarish_status_tabbar_cubit.dart';
import 'package:gas_flutter/feature/e_sifarish/model/my_sifaris_list_model.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifaris_type_model.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifarish_subtype_model.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/my_sifaris_count_view.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/my_sifaris_list_screen.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/sifaris_detail_screen.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/sifaris_registrtion_screen.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/sifaris_sub_type_screen.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/sifaris_type_list_screen.dart';
import 'package:gas_flutter/feature/e_sifarish/screen/sifarish_payment_screen.dart';
import 'package:gas_flutter/feature/educational/presentation/cubit/educational_list_cubit.dart';
import 'package:gas_flutter/feature/educational/presentation/screen/educational_list_screen.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alert_request_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_detail_screen.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_cancel_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_detail_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_request_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/admin_emergency_alert_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_list_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_request_screen.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_detail_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_detail_employee_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_detail_service_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/screen/health_care_detail_screen.dart';
import 'package:gas_flutter/feature/health/presentation/screen/health_care_list_screen.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_news_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_ward_detail_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/emergency_number_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_article_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_news_detail_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_notice_detail_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/important_place_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/nagarik_wada_patra_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/rules_and_regulation_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/screen/doit_news_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/emergency_number_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/gas_landing_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/home_module_pending_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/home_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/important_place_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/nagarik_wada_patra_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/nagarik_wada_patra_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/news_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/news_notice_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/notice_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/notice_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/palika_info_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/rules_and_regulation_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/view_more_news_feed_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/wada_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/ward_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/alert_respond_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/emergency_alert_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_request_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_respond_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_request_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/suggestion_respond_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/employee/employee_detali_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/employee/employee_list_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_respond_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_suggestion_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/representative/representative_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/representative/representative_list_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/request_planning_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/request_suggestion_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/save_news_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/suggestion_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/suggestion_respond_screen.dart';
import 'package:gas_flutter/feature/municipality_service/presentation/screen/munc_service_screen.dart';
import 'package:gas_flutter/feature/notification/presentation/screen/notification_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/account_deletion_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/change_password_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/faq_list_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/linked_device_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/change_email_phone_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/change_password_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/faq_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/linked_device_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/profile_complete_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/profile_edit_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/profile_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/support_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/terms_condition_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/website_info_screen.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourise_place_detail_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/screen/tourist_detail_screen.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/screen/tourist_list_screen.dart';
import 'package:gas_flutter/feature/weather/presentation/cubit/streamflow_cubit.dart';
import 'package:gas_flutter/feature/weather/presentation/cubit/weather_cubit.dart';
import 'package:gas_flutter/feature/weather/presentation/screen/stream_flow_screen.dart';
import 'package:gas_flutter/feature/weather/presentation/screen/weather_info_od.dart';
import 'package:gas_flutter/feature/weather/presentation/service/hiwat_river_service.dart';
import 'package:gas_flutter/feature/weather/presentation/service/hiwat_weather_service.dart';
import 'package:gas_flutter/feature/yojana/presentation/cubit/yojana_detail_cubit.dart';
import 'package:gas_flutter/feature/yojana/presentation/cubit/yojana_list_cubit.dart';
import 'package:gas_flutter/feature/yojana/presentation/screen/yojana_detail_screen.dart';
import 'package:gas_flutter/feature/yojana/presentation/screen/yojana_list_screen.dart';

import '../../feature/admin/feature/gunaso/presentation/screen/admin_forwardable_member_list_screen.dart';

class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final String? pageName = settings.name;
    final dynamic arg = settings.arguments;

    switch (pageName) {
      case RouteName.splashScreenRoute:
        return _fadeRoute(const SplashScreen());
      case RouteName.loginScreenRoute:
        return _fadeRoute(const AuthLoginScreen());

      case RouteName.registerScreenRoute:
        return _fadeRoute(const AuthSignupScreen());
      case RouteName.homeScreen:
        return _fadeRoute(const HomeScreen());

      case RouteName.serviceScreen:
        return _fadeRoute(const MuncServiceScreen());

      case RouteName.newsAndNoticeScreen:
        return _fadeRoute(const NewsNoticeScreen());

      case RouteName.notification:
        return _fadeRoute(const NotificationScreen());

      case RouteName.chatMessageScreen:
        return _fadeRoute(ChatMessageScreen(
          chatModel: arg != null
              ? arg as ChatHomeConversationItemModel
              : ChatHomeConversationItemModel(),
        ));

      case RouteName.homeModulePendingScreen:
        return _fadeRoute(const HomeModulePendingScreen());

      case RouteName.customCameraScreen:
        return _fadeRoute(const CustomCameraScreen());

      case RouteName.customGalleryScreen:
        return _fadeRoute(CustomImagePicker(
          viewModel: (arg != null)
              ? arg as CustomImagePickerViewModel
              : CustomImagePickerViewModel(),
        ));

      case RouteName.profileScreenRoute:
        return _cupertinoRoute(BlocProvider(
          create: (context) => AccountDeletionCubit(),
          child: const ProfileScreen(),
        ));

      case RouteName.kycUpdateProfile:
        return _cupertinoRoute(
          const CompleteProfileScreen(),
        );
      case RouteName.updateMobileOrEmailScreen:
        return _fadeRoute(UpdateMobileOrEmailScreen());

      case RouteName.profileEditScreenRoute:
        return _cupertinoRoute(
          const ProfileEditScreen(),
        );

      case RouteName.emergencyAlertScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => EmergencyAlertRequestCubit(),
            child: EmergencyAlertScreen(arg: arg as AlertScreenArgs),
          ),
        );

      /// Gunaso

      case RouteName.gunasoRequestScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => GunasoRequestCubit(),
            child: GunasoRequestScreen(
              arg: arg as GunanoRequestScreenArg,
            ),
          ),
        );
      case RouteName.gunasoListScreen:
        return _fadeRoute(
          GunasoListScreen(),
        );
      case RouteName.adminGunasoListScreen:
        return _fadeRoute(
          AdminGunasoListScreen(),
        );

      case RouteName.adminEmergencyAlertListScreen:
        return _fadeRoute(
          AdminEmergencyAlertScreen(),
        );

      case RouteName.adminEmergencyAlertDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => AlertRespondCubit(),
            child: AdminEmergencyDetailScreen(
              arg: arg != null ? arg as AdminEmergencyDetailScreenArg : null,
            ),
          ),
        );

      case RouteName.saveNewsScreen:
        return _fadeRoute(
          SaveNewsScreen(),
        );

      case RouteName.emergencyAlertDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => EmergencyAlertDetailCubit(),
            child: EmergencyAlertDetailScreen(
              emergencyDaoArg: arg as EmergencyAlertDetailScreenArg,
            ),
          ),
        );

      case RouteName.gunasoDetailScreen:
        return _fadeRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => GunasoDetailCubit(),
              ),
              BlocProvider(
                create: (context) => GunasoCancelCubit(),
              ),
            ],
            child: GunasoDetailScreen(
              arg: arg as GunasoDetailScreenArg,
            ),
          ),
        );
      case RouteName.adminGunasoDetailScreen:
        return _fadeRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => GunasoDetailCubit(),
              ),
              BlocProvider(
                create: (context) => GunasoCancelCubit(),
              ),
            ],
            child: AdminGunasoDetailScreen(
              arg: arg as AdminGunasoDetailScreenArg,
            ),
          ),
        );
      case RouteName.adminGunasoForwardScreen:
        return _fadeRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => GunasoForwardSubmissionCubit(),
              ),
              BlocProvider(
                create: (context) => EmployeeListCubit(),
              ),
              BlocProvider(
                create: (context) => GunasoManagementUserListCubit(),
              ),
            ],
            child: AdminForwardGunasoScreen(
              arg: arg as AdminForwardGunasoScreenArg,
            ),
          ),
        );

      case RouteName.adminForwardableMembersListScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => GunasoManagementUserListCubit(),
            child: AdminForwardableMemberListScreen(),
          ),
        );

      case RouteName.deparmentServiceScreen:
        return _fadeRoute(
          DepartmentServicesScreen(arg: arg as DepartmentServicesScreenArg),
        );

      case RouteName.deparmentDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => DepartmentDetailTabbarCubit(),
            child: DeparmentDetailScreen(arg: arg as DeparmentModel),
          ),
        );

      case RouteName.newDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => HomeArticleListCubit(),
            child: DeparmentNewsDetailScreen(articleId: arg as int),
          ),
        );

      case RouteName.noticeDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => HomeNoticeDetailCubit(),
            child: NoticeDetailScreen(arg: arg as NoticeDetailScreenArg),
          ),
        );
      // case RouteName.noticeDetailScreen:
      //   return _fadeRoute(
      //     BlocProvider(
      //       create: (context) => HomeNoticeDetailCubit(),
      //       child: NoticeDetailScreen(),
      //     ),
      //   );

      case RouteName.representiveDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => RepresentativeDetailCubit(),
            child: RepresentativeDetailScreen(id: arg as int),
          ),
        );

      case RouteName.employeeDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => EmployeeDetailCubit(),
            child: EmployeeDetailScreen(id: arg as int),
          ),
        );

      case RouteName.representiveListScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => RepresentativeListCubit(),
            child: const RepresentativeListScreen(),
          ),
        );

      case RouteName.employeeListScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => EmployeeListCubit(),
            child: const EmployeeListScreen(),
          ),
        );

      case RouteName.healthCareListScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => HealthCareListCubit(),
            child: const HealthCareListScreen(),
          ),
        );

      case RouteName.healthServiceDetailScreen:
        return _fadeRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => HealthCareDetailCubit(),
              ),
              BlocProvider(
                create: (context) => HealthDetailEmployeeListCubit(),
              ),
              BlocProvider(
                create: (context) => HealthDetailServiceListCubit(),
              ),
            ],
            child: HealthCareDetailScreen(
                viewModel: arg as HealthCareDetailScreenViewModel),
          ),
        );
      case RouteName.gasLandingRoute:
        return _fadeRoute(
          GasLandingScreen(),
        );

      case RouteName.educationalListScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => EducationalListCubit(),
            child: const EducationalListScreen(),
          ),
        );

      case RouteName.scanListScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => ScanListCubit(),
            child: const ScanListScreen(),
          ),
        );
      case RouteName.scanDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => ScanDetailCubit(),
            child: ScanDetailScreen(arg: arg as ScanDetailScreenArg),
          ),
        );

// Yojana Pragati Bibaran
      case RouteName.yojanaListScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => YojanaListCubit(),
            child: const YojanaListScreen(),
          ),
        );
      case RouteName.yojanaDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => YojanaDetailCubit(),
            child: YojanaDetailScreen(arg: arg as YojanaDetailScreenArg),
          ),
        );

      // Weather Broadcast
      case RouteName.weatherBroadcastScreen:
        return _fadeRoute(
          BlocProvider(
            create: (_) => WeatherCubit(HiwatWeatherService())
              ..loadWeather(
                district: 'KATHMANDU',
                gapa: 'Gokarneshwor',
                date: DateTime.now(), // ✅ current date
                isNepali: true,
              ),
            child: const WeatherBroadcastScreen(),
          ),
        );

      case RouteName.streamflowScreen:
        return _fadeRoute(
          BlocProvider(
            create: (_) => StreamflowCubit(StreamflowService())
              ..loadStreamflow(
                comid: 440784731, // river reach id Gokarneshor
                date: DateTime.now(),
              ),
            child: const StreamflowScreen(),
          ),
        );

// Tourist Screens
      case RouteName.touristListScreen:
        return _fadeRoute(
          TouristListScreen(
            isToshowAppbar: arg as bool,
          ),
        );

      case RouteName.touristDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => TourisePlaceDetailCubit(),
            child: TouristDetailScreen(arg: arg as TouristDetailScreenArg),
          ),
        );

      case RouteName.imagePreviewScreen:
        return _fadeRoute(
          ImagePreviewScreen(
            attachmentList: arg as List<AttachmentModel>,
          ),
        );
      case RouteName.emergencyNumberScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => EmergencyNumberCubit(),
            child: DoitEmergencyNumScreen(),
          ),
        );

      case RouteName.pdfViewer:
        return _fadeRoute(
          CustomPdfViewer(
            model: arg as PdfArgumentModel,
          ),
        );

      case RouteName.importantPlaces:
        return _fadeRoute(BlocProvider(
          create: (context) => ImportantPlaceCubit(),
          child: ImportantPlacesScreen(),
        ));

      case RouteName.rulesAndRegulation:
        return _fadeRoute(BlocProvider(
          create: (context) => RulesAndRegulationCubit(),
          child: RuleAndRegulationScreen(),
        ));
      case RouteName.palikaInfoScreen:
        return _fadeRoute(MunicipalityInfoScreen());

      case RouteName.viewMoreNewsFeedScreen:
        return _fadeRoute(ViewMoreNewsFeedScreen(
          viewModel:
              arg != null ? arg as ViewMoreViewModel : ViewMoreViewModel(),
        ));

      case RouteName.noticeScreen:
        return _fadeRoute(NoticeScreen());

      case RouteName.wadaPatraScreen:
        return _fadeRoute(BlocProvider(
          create: (context) => NagarikWadaPatraCubit(),
          child: NagarikWadaPatraScreen(),
        ));
      case RouteName.wadaPatraDetailScreen:
        return _fadeRoute(NagarikWadaPatraDetailScreen(
          arg: arg as DepartmentServicesScreenArg,
        ));

      case RouteName.newsDetailScreen:
        return _fadeRoute(BlocProvider(
          create: (context) => HomeNewsDetailCubit(),
          child: NewsDetailScreen(
            newsDetailArg: arg as NewsDetailScreenArg,
          ),
        ));

      case RouteName.doitNewsScreen:
        return _fadeRoute(BlocProvider(
          create: (context) => DoitNewsCubit(),
          child: DoitNewsScreen(),
        ));

      case RouteName.doitWardScreen:
        return _fadeRoute(DoitWardsScreen());

      case RouteName.wardDetailScreen:
        return _fadeRoute(MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => DoitWardDetailCubit(),
            ),
            BlocProvider(
              create: (context) => DepartmentDetailTabbarCubit(),
            ),
          ],
          child: WardDetailScreen(
            arg: arg as WardDetailScreenArg,
          ),
        ));

      case RouteName.otpVerificationScreenRoute:
        return _fadeRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => AuthOtpCubit(),
              ),
              BlocProvider(
                create: (context) => AuthOtpVerifyCubit(),
              ),
            ],
            child: AuthOtpVerificationScreen(
              args: arg as AuthOtpVerificationScreenArguments,
            ),
          ),
        );
      case RouteName.forgotPasswordScreenRoute:
        return _fadeRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => AuthOtpCubit(),
              ),
              BlocProvider(
                create: (context) => AuthForgotPassCubit(),
              ),
            ],
            child: AuthForgetPasswordScreen(),
          ),
        );

      /// chat
      case RouteName.chatSearchScreen:
        return _fadeRoute(ChatSearchScreen());
      case RouteName.planningRequestScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => PlanningRequestCubit(),
            child: RequestPlanningScreen(),
          ),
        );
      case RouteName.suggestionRequestScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => SuggestionRequestCubit(),
            child: RequestSuggestionScreen(),
          ),
        );
      case RouteName.suggestionDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => SuggestionDetailCubit(),
            child: SuggestionDetailScreen(
              suggestion: arg as SuggestionDetailScreenArg,
            ),
          ),
        );

      case RouteName.suggestionnRespondScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => SuggestionRespondCubit(),
            child: SuggestionPlanningRespondScreen(
              args: arg as SuggestionRespondScreenArguments,
            ),
          ),
        );

      case RouteName.planningRespondScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => PlanningRespondCubit(),
            child: PlanningRespondScreen(
              args: arg as PlanningRespondScreenArgs,
            ),
          ),
        );

      case RouteName.planningDetailScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => PlanningDetailCubit(),
            child: PlanningDetailScreen(
              planningArg: arg as PlanningDetailScreenArgs,
            ),
          ),
        );
      case RouteName.planningSuggestionScreen:
        return _fadeRoute(
          PlanningSuggestionScreen(),
        );

      case RouteName.websiteInfo:
        return _fadeRoute(
          const WebsiteInfoScreen(),
        );

      case RouteName.termsAndConditions:
        return _fadeRoute(
          const TermsConditionScreen(),
        );

      case RouteName.faq:
        return _fadeRoute(
          BlocProvider(
            create: (context) => FaqListCubit(),
            child: const FAQScreen(),
          ),
        );

      case RouteName.support:
        return _fadeRoute(
          const SupportScreen(),
        );

      case RouteName.changePassword:
        return _fadeRoute(
          BlocProvider(
            create: (context) => ChangePasswordCubit(),
            child: ChangePasswordScreen(
              args: arg != null ? arg as ChangePassArg : null,
            ),
          ),
        );

      case RouteName.linkedDevices:
        return _fadeRoute(
          BlocProvider(
            create: (context) => LinkedDeviceCubit(),
            child: LinkedDeviceScreen(),
          ),
        );

      case RouteName.authDeleteUserCheckPassScreen:
        return _fadeRoute(
          BlocProvider(
            create: (context) => AccountDeletionCubit(),
            child: AuthDeleteAccountCheckPassScreen(),
          ),
        );

      /// =============================Sifarish Screens ====================================================================

      case RouteName.sifarishMainScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider.value(
                value: getIt<SifarisListBloc>(),
              ),
              BlocProvider(
                create: (context) => SifarishStatusTabbarCubit(),
              ),
            ],
            child: MySifarisListScreen(),
          ),
        );

      case RouteName.sifarisTypeListScreen:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => SifarisTypeBloc(),
                  child: SifarisTypeListScreen(),
                ));
      case RouteName.sifarisSubTypeListScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SifarishSubtypeBloc(),
            child: SifarisSubListType(arg as SifarisTypeModel),
          ),
        );

      case RouteName.sifarisCountListScreen:
        return MaterialPageRoute(
          builder: (_) => MySifarishCountListScreen(
            sifarisCountModel: arg as MySifarisCountModel,
          ),
        );

      case RouteName.sifarishPaymentScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<SifarishCheckPaymentBloc>(
                create: (context) => SifarishCheckPaymentBloc(),
              ),
              BlocProvider<SifarishDetailBloc>.value(
                value: getIt<SifarishDetailBloc>(),
              ),
            ],
            child: SifarishPaymentScreen(
              paymentModel: arg as SifarishPaymentModel,
            ),
          ),
        );

      case RouteName.sifarisRegistrationScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => SifarishFormBloc(),
              ),
              BlocProvider(
                create: (context) => ApplySifarisBloc(),
              ),
              BlocProvider.value(
                value: getIt<SifarisListBloc>(),
              ),
              BlocProvider(
                create: (context) => GetHouseLandInfoSifarishCubit(),
              )
            ],
            child: SifarisRegistrationScreen(
              arg as SifarisSubtypeModel,
            ),
          ),
        );
      case RouteName.sifarisDetailScreen:
        return MaterialPageRoute(
            builder: (_) => BlocProvider<SifarishDetailBloc>.value(
                  value: getIt<SifarishDetailBloc>(),
                  child: SifarisDetailScreen(arg as MySifarisListModel),
                ));

      //  case RouteName.chatMessageScreen:
      //       return _fadeRoute(WardDetailScreen(
      //         arg: arg as WardDetailScreenArg,
      //       ));

      default:
        return _errorRoute();
    }
  }

  // Default Error Route
  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
          child: Text("404 - Page Not Found"),
        ),
      ),
    );
  }

  // Cupertino-style transition (iOS-like)
  static Route<dynamic> _cupertinoRoute(Widget page) {
    return CupertinoPageRoute(builder: (_) => page);
  }

  // Fade Transition Route
  static PageRouteBuilder _fadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
