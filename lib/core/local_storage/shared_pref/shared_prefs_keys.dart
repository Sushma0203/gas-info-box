interface class PermissionKeys {
  String get cameraCountKey => 'cameraCountKey';

  String get galleryKey => 'galleryKey';

  String get galleryCountKey => 'galleryCountKey';

  String get microPhoneKey => 'microPhoneKey';

  String get microPhoneCountKey => 'microPhoneCountKey';

  String get storageKey => 'storageKey';

  String get storageCountKey => 'storageCountKey';

  String get contactKey => 'contactKey';

  String get contactCountKey => 'contactCountKey';
}

interface class FirebaseKeys {
  String get fcmTokenKey => 'fcmTokenKey';
  String get fingerPrint => 'fingerPrint';

  String get fcmTopicKey => 'fcmTopicKey';

  String get fcmTopicName => 'fcmTopicName';
}

class SharedPrefsKeys {
  SharedPrefsKeys._();

  static String get appThemeKey => 'appThemeKey';

  static String get localizationKey => 'localizationKey';

  static String get loginUserName => 'loginUserName';

  static String get accessToken => 'accessToken';
  static String get currentPassword => 'currentPassword';

  static String get userRole => 'user-role';
  static String get gunasoAdministratorRole => 'gunaso_administrator';

  static String get tenantId => 'tenantId';

  static String get tenantDomain => 'tenantDomain';

  static String get currentUserId => 'currentUserId';

  static PermissionKeys get permissionKeys => PermissionKeys();

  static FirebaseKeys get firebaseKeys => FirebaseKeys();
}
