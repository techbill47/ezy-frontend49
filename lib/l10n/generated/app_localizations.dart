import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'EZY'**
  String get appTitle;

  /// No description provided for @bootstrapError.
  ///
  /// In en, this message translates to:
  /// **'EZY could not load its startup settings.'**
  String get bootstrapError;

  /// No description provided for @brandByTekcon.
  ///
  /// In en, this message translates to:
  /// **'BY TEKCON'**
  String get brandByTekcon;

  /// No description provided for @tekconWordmark.
  ///
  /// In en, this message translates to:
  /// **'tekcon'**
  String get tekconWordmark;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Attendance, made simpler.'**
  String get splashTagline;

  /// No description provided for @onboardingTitleOne.
  ///
  /// In en, this message translates to:
  /// **'Attendance, without the paperwork'**
  String get onboardingTitleOne;

  /// No description provided for @onboardingBodyOne.
  ///
  /// In en, this message translates to:
  /// **'Check in to your classes with a quick Bluetooth signal and a confirmation on your phone.'**
  String get onboardingBodyOne;

  /// No description provided for @onboardingTitleTwo.
  ///
  /// In en, this message translates to:
  /// **'Ready when the network is not'**
  String get onboardingTitleTwo;

  /// No description provided for @onboardingBodyTwo.
  ///
  /// In en, this message translates to:
  /// **'Your confirmed check-ins stay safely on your phone until they can sync.'**
  String get onboardingBodyTwo;

  /// No description provided for @onboardingTitleThree.
  ///
  /// In en, this message translates to:
  /// **'One account, two views'**
  String get onboardingTitleThree;

  /// No description provided for @onboardingBodyThree.
  ///
  /// In en, this message translates to:
  /// **'Students and coordinators use the same account, with the right tools when they need them.'**
  String get onboardingBodyThree;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your matricule and 4-digit PIN.'**
  String get loginSubtitle;

  /// No description provided for @matricule.
  ///
  /// In en, this message translates to:
  /// **'Matricule'**
  String get matricule;

  /// No description provided for @matriculeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. UBa24E0001'**
  String get matriculeHint;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'4-digit PIN'**
  String get pin;

  /// No description provided for @pinHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get pinHint;

  /// No description provided for @forgotPin.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN? Ask your class coordinator to reset it.'**
  String get forgotPin;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginButton;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'New to EZY?'**
  String get noAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create a student account'**
  String get createAccount;

  /// No description provided for @loginNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'Signing in needs an internet connection.'**
  String get loginNeedsInternet;

  /// No description provided for @loginNotConnected.
  ///
  /// In en, this message translates to:
  /// **'The login service is not connected yet.'**
  String get loginNotConnected;

  /// No description provided for @invalidMatricule.
  ///
  /// In en, this message translates to:
  /// **'Enter your matricule.'**
  String get invalidMatricule;

  /// No description provided for @invalidPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your 4-digit PIN.'**
  String get invalidPin;

  /// No description provided for @consentTitle.
  ///
  /// In en, this message translates to:
  /// **'Your information, handled clearly'**
  String get consentTitle;

  /// No description provided for @consentBody.
  ///
  /// In en, this message translates to:
  /// **'Before registration opens, EZY will explain what information it collects, why it is needed, how long it is kept, and link to the privacy policy.'**
  String get consentBody;

  /// No description provided for @consentAcknowledgement.
  ///
  /// In en, this message translates to:
  /// **'You will review and agree to the full consent notice before entering account details.'**
  String get consentAcknowledgement;

  /// No description provided for @continueToRegistration.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueToRegistration;

  /// No description provided for @registrationNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Registration options need an internet connection and the school service is not connected yet.'**
  String get registrationNotConnected;

  /// No description provided for @offlineLabel.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get offlineLabel;

  /// No description provided for @onlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get onlineLabel;

  /// No description provided for @loadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingTitle;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @emptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get emptyTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @languageNote.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageNote;

  /// No description provided for @onboardingPageOne.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get onboardingPageOne;

  /// No description provided for @onboardingPageTwo.
  ///
  /// In en, this message translates to:
  /// **'Offline-ready'**
  String get onboardingPageTwo;

  /// No description provided for @onboardingPageThree.
  ///
  /// In en, this message translates to:
  /// **'One account'**
  String get onboardingPageThree;

  /// No description provided for @registrationSchoolTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do you study?'**
  String get registrationSchoolTitle;

  /// No description provided for @registrationSchoolSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This helps us find the right classes.'**
  String get registrationSchoolSubtitle;

  /// No description provided for @registrationStep1.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 3'**
  String get registrationStep1;

  /// No description provided for @registrationStep2.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 3'**
  String get registrationStep2;

  /// No description provided for @registrationStep3.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 3'**
  String get registrationStep3;

  /// No description provided for @school.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get school;

  /// No description provided for @schoolSample.
  ///
  /// In en, this message translates to:
  /// **'NAHPI, University of Bamenda'**
  String get schoolSample;

  /// No description provided for @department.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get department;

  /// No description provided for @departmentSample.
  ///
  /// In en, this message translates to:
  /// **'Mechanical Engineering'**
  String get departmentSample;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @selectLevel.
  ///
  /// In en, this message translates to:
  /// **'Select your level'**
  String get selectLevel;

  /// No description provided for @yearOne.
  ///
  /// In en, this message translates to:
  /// **'Year 1'**
  String get yearOne;

  /// No description provided for @yearTwo.
  ///
  /// In en, this message translates to:
  /// **'Year 2'**
  String get yearTwo;

  /// No description provided for @yearThree.
  ///
  /// In en, this message translates to:
  /// **'Year 3'**
  String get yearThree;

  /// No description provided for @yearFour.
  ///
  /// In en, this message translates to:
  /// **'Year 4'**
  String get yearFour;

  /// No description provided for @registrationDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your details'**
  String get registrationDetailsTitle;

  /// No description provided for @registrationDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your details exactly as they appear on your school record.'**
  String get registrationDetailsSubtitle;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get fullNameHint;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'+237 6XX XXX XXX'**
  String get phoneNumberHint;

  /// No description provided for @confirmPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get confirmPin;

  /// No description provided for @confirmPinHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN again'**
  String get confirmPinHint;

  /// No description provided for @enterYourMatricule.
  ///
  /// In en, this message translates to:
  /// **'Enter your matricule'**
  String get enterYourMatricule;

  /// No description provided for @registrationContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get registrationContinue;

  /// No description provided for @createAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountAction;

  /// No description provided for @invalidName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name.'**
  String get invalidName;

  /// No description provided for @invalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get invalidPhone;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'The PINs do not match.'**
  String get pinMismatch;

  /// No description provided for @matriculePatternHint.
  ///
  /// In en, this message translates to:
  /// **'Use your school matricule, for example UBa24E0123.'**
  String get matriculePatternHint;

  /// No description provided for @registrationNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'Registration needs an internet connection.'**
  String get registrationNeedsInternet;

  /// No description provided for @facePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a face photo'**
  String get facePhotoTitle;

  /// No description provided for @facePhotoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Face only, so your coordinator can recognise you.'**
  String get facePhotoSubtitle;

  /// No description provided for @facePhotoGuidance.
  ///
  /// In en, this message translates to:
  /// **'Look straight at the camera in good light.'**
  String get facePhotoGuidance;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @skipPhoto.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipPhoto;

  /// No description provided for @cameraNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Camera setup is not connected yet.'**
  String get cameraNotConnected;

  /// No description provided for @privacyPointName.
  ///
  /// In en, this message translates to:
  /// **'Name and matricule'**
  String get privacyPointName;

  /// No description provided for @privacyPointNameDetail.
  ///
  /// In en, this message translates to:
  /// **'To identify your account'**
  String get privacyPointNameDetail;

  /// No description provided for @privacyPointPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get privacyPointPhone;

  /// No description provided for @privacyPointPhoneDetail.
  ///
  /// In en, this message translates to:
  /// **'To reach you about your account'**
  String get privacyPointPhoneDetail;

  /// No description provided for @privacyPointPhoto.
  ///
  /// In en, this message translates to:
  /// **'Face photo'**
  String get privacyPointPhoto;

  /// No description provided for @privacyPointPhotoDetail.
  ///
  /// In en, this message translates to:
  /// **'To help your coordinator confirm your identity'**
  String get privacyPointPhotoDetail;

  /// No description provided for @privacyPointAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance records'**
  String get privacyPointAttendance;

  /// No description provided for @privacyPointAttendanceDetail.
  ///
  /// In en, this message translates to:
  /// **'To record your class attendance'**
  String get privacyPointAttendanceDetail;

  /// No description provided for @privacyPolicyLink.
  ///
  /// In en, this message translates to:
  /// **'Read EZY’s privacy policy'**
  String get privacyPolicyLink;

  /// No description provided for @privacyPolicyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The privacy policy must be published before registration opens.'**
  String get privacyPolicyUnavailable;

  /// No description provided for @agreeAndCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Agree and create account'**
  String get agreeAndCreateAccount;

  /// No description provided for @thisIsNotMeTitle.
  ///
  /// In en, this message translates to:
  /// **'This matricule is already taken'**
  String get thisIsNotMeTitle;

  /// No description provided for @thisIsNotMeBody.
  ///
  /// In en, this message translates to:
  /// **'If this is your matricule and you did not register it, report this. Your account will be locked until we look into it.'**
  String get thisIsNotMeBody;

  /// No description provided for @reportThis.
  ///
  /// In en, this message translates to:
  /// **'Report this'**
  String get reportThis;

  /// No description provided for @reportMessage.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get reportMessage;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @reportNotMeNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'This report needs an internet connection.'**
  String get reportNotMeNeedsInternet;

  /// No description provided for @accountLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account locked'**
  String get accountLockedTitle;

  /// No description provided for @accountLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong PINs. You can try again when the timer ends.'**
  String get accountLockedBody;

  /// No description provided for @deviceNotAllowedTitle.
  ///
  /// In en, this message translates to:
  /// **'This phone is not linked to your account'**
  String get deviceNotAllowedTitle;

  /// No description provided for @deviceNotAllowedBody.
  ///
  /// In en, this message translates to:
  /// **'Your account is already linked to another phone. Ask your class coordinator to reset your PIN before signing in on this phone.'**
  String get deviceNotAllowedBody;

  /// No description provided for @retryIn.
  ///
  /// In en, this message translates to:
  /// **'Try again in'**
  String get retryIn;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// No description provided for @setNewPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Set your new PIN'**
  String get setNewPinTitle;

  /// No description provided for @temporaryPin.
  ///
  /// In en, this message translates to:
  /// **'Temporary PIN'**
  String get temporaryPin;

  /// No description provided for @newPin.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get newPin;

  /// No description provided for @savePin.
  ///
  /// In en, this message translates to:
  /// **'Save PIN'**
  String get savePin;

  /// No description provided for @pinResetNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'Changing your PIN needs an internet connection.'**
  String get pinResetNeedsInternet;

  /// No description provided for @forgotPinResetHint.
  ///
  /// In en, this message translates to:
  /// **'Don’t want to wait? Ask your class coordinator to reset your PIN.'**
  String get forgotPinResetHint;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'New version available'**
  String get updateAvailable;

  /// No description provided for @updateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateAction;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @a11yOnboardingPage.
  ///
  /// In en, this message translates to:
  /// **'Onboarding page'**
  String get a11yOnboardingPage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
