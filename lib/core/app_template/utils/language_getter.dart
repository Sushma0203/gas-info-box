import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/language_cubit.dart';

bool get isEnglish => getIt<LanguageCubit>().state;
