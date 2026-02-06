import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/global_data/global_bloc_providers.dart';
import 'package:gas_flutter/core/localization/language_cubit.dart';
import 'package:gas_flutter/core/localization/localization_service.dart';
import 'package:gas_flutter/core/routing/go_route_config.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_generator.dart';
import 'package:gas_flutter/core/theme/app_theme.dart';
import 'package:gas_flutter/core/theme/theme_cubit.dart';

class GasMainScreen extends StatefulWidget {
  const GasMainScreen({super.key});

  @override
  State<GasMainScreen> createState() => _GasMainScreenState();
}

class _GasMainScreenState extends State<GasMainScreen> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: GlobalBlocProvider().globalBlocProvider,
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, bool isLightTheme) {
          return BlocBuilder<LanguageCubit, bool>(
            builder: (context, isEnglish) {
              return ScreenUtilInit(
                designSize: Size(
                  MediaQuery.sizeOf(context).width,
                  MediaQuery.sizeOf(context).height,
                ),
                minTextAdapt: true,
                splitScreenMode: true,
                builder: (_, child) {
                  return MaterialApp(
                    navigatorKey: NavigationService.navigatorKey,
                    onGenerateRoute: RouteGenerator.generateRoute,
                    debugShowCheckedModeBanner: false,
                    initialRoute: getInitialLocation,
                    theme: appThemeData[AppTheme.lightTheme],
                    darkTheme: appThemeData[AppTheme.darkTheme],
                    themeMode: isLightTheme ? ThemeMode.light : ThemeMode.dark,
                    supportedLocales: LocalizationService().supportedLocales,
                    localizationsDelegates:
                        LocalizationService().localizationsDelegates,
                    locale: LocalizationService().getCurrentLocales(isEnglish),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
