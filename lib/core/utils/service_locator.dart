import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/filter_sifaris/filter_sifaris_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifaris_info/sifarish_info_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_detail/sifarish_detail_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_list/sifaris_list_bloc.dart';
import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;
Future<void> serviceLocator() async {
  // locator.registerSingleton<ApiManager>(ApiManager());
}
