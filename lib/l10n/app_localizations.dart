import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ne.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ne')
  ];

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @mobile_num.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobile_num;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirm_password;

  /// No description provided for @sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @fire_brigade.
  ///
  /// In en, this message translates to:
  /// **'Fire Truck'**
  String get fire_brigade;

  /// No description provided for @ambulance.
  ///
  /// In en, this message translates to:
  /// **'Ambulance'**
  String get ambulance;

  /// No description provided for @drinage.
  ///
  /// In en, this message translates to:
  /// **'Drinage'**
  String get drinage;

  /// No description provided for @sab_bahan.
  ///
  /// In en, this message translates to:
  /// **'शववाहन'**
  String get sab_bahan;

  /// No description provided for @sadak_khaneko.
  ///
  /// In en, this message translates to:
  /// **'Sadak Khaneko'**
  String get sadak_khaneko;

  /// No description provided for @disaster.
  ///
  /// In en, this message translates to:
  /// **'Disaster'**
  String get disaster;

  /// No description provided for @street_light.
  ///
  /// In en, this message translates to:
  /// **'Street Light'**
  String get street_light;

  /// No description provided for @dairy_cattle.
  ///
  /// In en, this message translates to:
  /// **'Dairy Cattle'**
  String get dairy_cattle;

  /// No description provided for @ward_info_desc.
  ///
  /// In en, this message translates to:
  /// **'Information of the wards of the municipality'**
  String get ward_info_desc;

  /// No description provided for @palika_jankari.
  ///
  /// In en, this message translates to:
  /// **'Information of the Municipality'**
  String get palika_jankari;

  /// No description provided for @emergency_alert.
  ///
  /// In en, this message translates to:
  /// **'Emergency Alert'**
  String get emergency_alert;

  /// No description provided for @complaint.
  ///
  /// In en, this message translates to:
  /// **'Complaint'**
  String get complaint;

  /// No description provided for @news_notice.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get news_notice;

  /// No description provided for @see_more.
  ///
  /// In en, this message translates to:
  /// **'See More'**
  String get see_more;

  /// No description provided for @see_less.
  ///
  /// In en, this message translates to:
  /// **'See Less'**
  String get see_less;

  /// No description provided for @representatives.
  ///
  /// In en, this message translates to:
  /// **'Representatives'**
  String get representatives;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get employee;

  /// No description provided for @municipality_name.
  ///
  /// In en, this message translates to:
  /// **'Gokarneshwor Municipality'**
  String get municipality_name;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Jorpati, Kathmandu'**
  String get address;

  /// No description provided for @department.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get department;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'others'**
  String get others;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @tourist.
  ///
  /// In en, this message translates to:
  /// **'Tourist'**
  String get tourist;

  /// No description provided for @view_all.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get view_all;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @login_required.
  ///
  /// In en, this message translates to:
  /// **'Login Required*'**
  String get login_required;

  /// No description provided for @login_required_desc.
  ///
  /// In en, this message translates to:
  /// **'To use the services of the Gokarneshwor Sewa app, please log in.'**
  String get login_required_desc;

  /// No description provided for @rules_and_regulation.
  ///
  /// In en, this message translates to:
  /// **'Rules & Regulation'**
  String get rules_and_regulation;

  /// No description provided for @representative.
  ///
  /// In en, this message translates to:
  /// **'Representatives'**
  String get representative;

  /// No description provided for @important_places.
  ///
  /// In en, this message translates to:
  /// **'Important Places'**
  String get important_places;

  /// No description provided for @emergencyNum.
  ///
  /// In en, this message translates to:
  /// **'Emergency Number'**
  String get emergencyNum;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ne'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ne': return AppLocalizationsNe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
