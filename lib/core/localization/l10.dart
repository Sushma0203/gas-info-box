import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/l10n/app_localizations.dart';

AppLocalizations get l10 =>
    AppLocalizations.of(getIt<NavigationService>().getNavigationContext())!;
