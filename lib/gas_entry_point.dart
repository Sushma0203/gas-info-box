import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:gas_flutter/core/config/dependency_config.dart';
import 'package:gas_flutter/core/config/environment_config.dart';
import 'package:gas_flutter/core/config/firebase_config.dart';
import 'package:gas_flutter/core/config/google_ping_config.dart';
import 'package:gas_flutter/core/config/local_database_config.dart';
import 'package:gas_flutter/core/config/network_config.dart';
import 'package:gas_flutter/core/config/security_config.dart';
import 'package:gas_flutter/core/config/shared_preference_config.dart';
import 'package:gas_flutter/core/firebase/firebase_service_impl.dart';
import 'package:gas_flutter/core/utils/service_locator.dart';

import 'package:gas_flutter/gas_main_screen.dart';

class GasEntryPoint {
  GasEntryPoint._();

  static void init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await EnvironmentConfigurator().configure();
    if (Platform.isAndroid) {
      await Firebase.initializeApp(
          options: FirebaseOptions(
        apiKey: 'AIzaSyBnMOblhHMUCY_Ng0f-uO58P2eIEM64uvY',
        appId: '1:746617280057:android:010174d364470623c75fe8',
        messagingSenderId: '746617280057',
        projectId: 'gokarneshwor-municipality',
        storageBucket: 'gokarneshwor-municipality.firebasestorage.app',
      ));
    } else {
      await Firebase.initializeApp();
    }

    await Future.wait([
      GooglePingConfigurator().configure(),
      SecurityConfigurator().configure(),
      FlutterDownloader.initialize(debug: true),
      NetworkConfigurator().configure(),
      DependencyConfigurator().configure(),
      FirebaseConfigurator().configure(),
      LocalDatabaseConfigurator().configure(),
      SharedPreferenceConfig().configure(),
      absFirebaseServicesImpl.initializeAllFirebaseServices(),
    ]);

    runApp(
      GasMainScreen(),
    );
  }
}
