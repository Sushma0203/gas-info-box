import 'package:flutter/material.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/theme/dark_theme.dart';

import 'light_theme.dart';

Map<AppTheme, ThemeData> get appThemeData => <AppTheme, ThemeData>{
      AppTheme.lightTheme: lightTheme,
      AppTheme.darkTheme: darkTheme,
    };
