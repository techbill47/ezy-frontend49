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

  /// No description provided for @startupLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get startupLoading;

  /// No description provided for @startupPreview.
  ///
  /// In en, this message translates to:
  /// **'Sample preview data'**
  String get startupPreview;

  /// No description provided for @startupStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get startupStudent;

  /// No description provided for @startupCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Class coordinator'**
  String get startupCoordinator;

  /// No description provided for @startupCourseName.
  ///
  /// In en, this message translates to:
  /// **'Thermodynamics'**
  String get startupCourseName;

  /// No description provided for @startupCourseDetail.
  ///
  /// In en, this message translates to:
  /// **'MEC 201 · Mark attendance when the session is live'**
  String get startupCourseDetail;

  /// No description provided for @startupStartSession.
  ///
  /// In en, this message translates to:
  /// **'Start a session'**
  String get startupStartSession;

  /// No description provided for @startupCoordinatorDashboard.
  ///
  /// In en, this message translates to:
  /// **'Your coordinator dashboard'**
  String get startupCoordinatorDashboard;

  /// No description provided for @switchToCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Switch to coordinator'**
  String get switchToCoordinator;

  /// No description provided for @switchToStudent.
  ///
  /// In en, this message translates to:
  /// **'Switch to student'**
  String get switchToStudent;

  /// No description provided for @startupSwitchingToCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Switching to coordinator'**
  String get startupSwitchingToCoordinator;

  /// No description provided for @startupSwitchingToStudent.
  ///
  /// In en, this message translates to:
  /// **'Switching to student'**
  String get startupSwitchingToStudent;

  /// No description provided for @startupSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get startupSyncNow;

  /// No description provided for @startupSyncPreview.
  ///
  /// In en, this message translates to:
  /// **'Sync preview only — attendance services are not connected yet.'**
  String get startupSyncPreview;

  /// No description provided for @startupReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay app opening'**
  String get startupReplay;

  /// No description provided for @startupGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get startupGetStarted;

  /// No description provided for @startupSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account'**
  String get startupSignIn;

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

  /// No description provided for @studentPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Student screen previews'**
  String get studentPreviewLabel;

  /// No description provided for @previewData.
  ///
  /// In en, this message translates to:
  /// **'Sample preview data'**
  String get previewData;

  /// No description provided for @previewStudentName.
  ///
  /// In en, this message translates to:
  /// **'Ambe'**
  String get previewStudentName;

  /// No description provided for @previewMatricule.
  ///
  /// In en, this message translates to:
  /// **'UBa24E0123'**
  String get previewMatricule;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @payWithin.
  ///
  /// In en, this message translates to:
  /// **'Pay within 1 day 23 hours'**
  String get payWithin;

  /// No description provided for @semesterFee.
  ///
  /// In en, this message translates to:
  /// **'Semester fee'**
  String get semesterFee;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// No description provided for @feeAmount.
  ///
  /// In en, this message translates to:
  /// **'500 XAF'**
  String get feeAmount;

  /// No description provided for @markAttendance.
  ///
  /// In en, this message translates to:
  /// **'Mark attendance'**
  String get markAttendance;

  /// No description provided for @waitingOneCheckin.
  ///
  /// In en, this message translates to:
  /// **'1 check-in waiting'**
  String get waitingOneCheckin;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @recentCourses.
  ///
  /// In en, this message translates to:
  /// **'Recent courses'**
  String get recentCourses;

  /// No description provided for @courseThermodynamics.
  ///
  /// In en, this message translates to:
  /// **'Thermodynamics'**
  String get courseThermodynamics;

  /// No description provided for @courseFluidMechanics.
  ///
  /// In en, this message translates to:
  /// **'Fluid Mechanics'**
  String get courseFluidMechanics;

  /// No description provided for @courseEngineeringMath.
  ///
  /// In en, this message translates to:
  /// **'Engineering Maths'**
  String get courseEngineeringMath;

  /// No description provided for @courseCodeThermodynamics.
  ///
  /// In en, this message translates to:
  /// **'ENG 201'**
  String get courseCodeThermodynamics;

  /// No description provided for @present.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get present;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// No description provided for @attendanceToday.
  ///
  /// In en, this message translates to:
  /// **'Today · 2 of 3 sessions'**
  String get attendanceToday;

  /// No description provided for @listeningForClass.
  ///
  /// In en, this message translates to:
  /// **'Listening for your class'**
  String get listeningForClass;

  /// No description provided for @keepPhoneOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep this screen open. Your phone is listening for the class signal.'**
  String get keepPhoneOpen;

  /// No description provided for @notHearing.
  ///
  /// In en, this message translates to:
  /// **'Not hearing it?'**
  String get notHearing;

  /// No description provided for @bluetoothEnabled.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is on'**
  String get bluetoothEnabled;

  /// No description provided for @nearbyPermissionEnabled.
  ///
  /// In en, this message translates to:
  /// **'Nearby devices permission is allowed'**
  String get nearbyPermissionEnabled;

  /// No description provided for @phoneCloseToCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Move closer to your coordinator’s phone'**
  String get phoneCloseToCoordinator;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirmItsYou.
  ///
  /// In en, this message translates to:
  /// **'Confirm it’s you'**
  String get confirmItsYou;

  /// No description provided for @phoneHearsClass.
  ///
  /// In en, this message translates to:
  /// **'Your phone heard the class signal. Confirm to record your attendance.'**
  String get phoneHearsClass;

  /// No description provided for @touchFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Touch the fingerprint sensor'**
  String get touchFingerprint;

  /// No description provided for @usePhonePasscode.
  ///
  /// In en, this message translates to:
  /// **'Use phone passcode'**
  String get usePhonePasscode;

  /// No description provided for @useCheckinPin.
  ///
  /// In en, this message translates to:
  /// **'Use check-in PIN'**
  String get useCheckinPin;

  /// No description provided for @confirmationNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Phone confirmation is not connected yet.'**
  String get confirmationNotConnected;

  /// No description provided for @attendanceSaved.
  ///
  /// In en, this message translates to:
  /// **'Attendance saved'**
  String get attendanceSaved;

  /// No description provided for @expiresIn14Days.
  ///
  /// In en, this message translates to:
  /// **'Your check-in is saved on this phone. It can sync within 14 days.'**
  String get expiresIn14Days;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @seeWaitingCheckins.
  ///
  /// In en, this message translates to:
  /// **'See waiting check-ins'**
  String get seeWaitingCheckins;

  /// No description provided for @waitingToSync.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get waitingToSync;

  /// No description provided for @offlineQueueNotice.
  ///
  /// In en, this message translates to:
  /// **'You’re offline. Check-ins will sync when you’re back online.'**
  String get offlineQueueNotice;

  /// No description provided for @expiresInDays.
  ///
  /// In en, this message translates to:
  /// **'Expires in {days} days'**
  String expiresInDays(String days);

  /// No description provided for @expiredNotMarked.
  ///
  /// In en, this message translates to:
  /// **'Expired, not marked'**
  String get expiredNotMarked;

  /// No description provided for @attendanceByCourse.
  ///
  /// In en, this message translates to:
  /// **'Attendance by course'**
  String get attendanceByCourse;

  /// No description provided for @overall.
  ///
  /// In en, this message translates to:
  /// **'Overall'**
  String get overall;

  /// No description provided for @atRisk.
  ///
  /// In en, this message translates to:
  /// **'At risk'**
  String get atRisk;

  /// No description provided for @expiredNotes.
  ///
  /// In en, this message translates to:
  /// **'Expired, not marked check-ins appear here.'**
  String get expiredNotes;

  /// No description provided for @proofOfAttendance.
  ///
  /// In en, this message translates to:
  /// **'Proof of attendance'**
  String get proofOfAttendance;

  /// No description provided for @proofDescription.
  ///
  /// In en, this message translates to:
  /// **'A PDF of your attendance for this semester, formatted for your coordinator.'**
  String get proofDescription;

  /// No description provided for @samplePdfFilename.
  ///
  /// In en, this message translates to:
  /// **'EZY_attendance_UBa24E0123.pdf'**
  String get samplePdfFilename;

  /// No description provided for @sharePDF.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get sharePDF;

  /// No description provided for @generateAgain.
  ///
  /// In en, this message translates to:
  /// **'Generate again'**
  String get generateAgain;

  /// No description provided for @pdfNotConnected.
  ///
  /// In en, this message translates to:
  /// **'PDF generation is not connected yet.'**
  String get pdfNotConnected;

  /// No description provided for @setCheckinPin.
  ///
  /// In en, this message translates to:
  /// **'Set your check-in PIN'**
  String get setCheckinPin;

  /// No description provided for @checkinPinExplanation.
  ///
  /// In en, this message translates to:
  /// **'If your phone has no screen lock, use this PIN to confirm check-ins.'**
  String get checkinPinExplanation;

  /// No description provided for @newCheckinPin.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get newCheckinPin;

  /// No description provided for @pinSaved.
  ///
  /// In en, this message translates to:
  /// **'Your check-in PIN is saved securely on this phone.'**
  String get pinSaved;

  /// No description provided for @syncNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Sync is not connected yet.'**
  String get syncNotConnected;

  /// No description provided for @settingsNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Settings are not part of this screen milestone yet.'**
  String get settingsNotConnected;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @myAttendance.
  ///
  /// In en, this message translates to:
  /// **'My attendance'**
  String get myAttendance;

  /// No description provided for @currentSemester.
  ///
  /// In en, this message translates to:
  /// **'Current semester'**
  String get currentSemester;

  /// No description provided for @previewScreenB1.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get previewScreenB1;

  /// No description provided for @previewScreenB2.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get previewScreenB2;

  /// No description provided for @previewScreenB3.
  ///
  /// In en, this message translates to:
  /// **'Confirm attendance'**
  String get previewScreenB3;

  /// No description provided for @previewScreenB4.
  ///
  /// In en, this message translates to:
  /// **'Check-in result'**
  String get previewScreenB4;

  /// No description provided for @previewScreenB5.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get previewScreenB5;

  /// No description provided for @previewScreenB6.
  ///
  /// In en, this message translates to:
  /// **'My attendance'**
  String get previewScreenB6;

  /// No description provided for @previewScreenB7.
  ///
  /// In en, this message translates to:
  /// **'Proof of attendance'**
  String get previewScreenB7;

  /// No description provided for @previewScreenB8.
  ///
  /// In en, this message translates to:
  /// **'Set check-in PIN'**
  String get previewScreenB8;

  /// No description provided for @checkinCountWaiting.
  ///
  /// In en, this message translates to:
  /// **'3 check-ins waiting'**
  String get checkinCountWaiting;

  /// No description provided for @todayAtTime.
  ///
  /// In en, this message translates to:
  /// **'Today, 8:02'**
  String get todayAtTime;

  /// No description provided for @mondayAtTime.
  ///
  /// In en, this message translates to:
  /// **'Mon, 10:15'**
  String get mondayAtTime;

  /// No description provided for @fridayAtTime.
  ///
  /// In en, this message translates to:
  /// **'Fri, 14:00'**
  String get fridayAtTime;

  /// No description provided for @saturdayAtTime.
  ///
  /// In en, this message translates to:
  /// **'Sat, 9:00'**
  String get saturdayAtTime;

  /// No description provided for @courseCodeFluid.
  ///
  /// In en, this message translates to:
  /// **'MEC 205'**
  String get courseCodeFluid;

  /// No description provided for @courseCodeEngineering.
  ///
  /// In en, this message translates to:
  /// **'MAT 201'**
  String get courseCodeEngineering;

  /// No description provided for @sessions24.
  ///
  /// In en, this message translates to:
  /// **'24 sessions'**
  String get sessions24;

  /// No description provided for @sessions22.
  ///
  /// In en, this message translates to:
  /// **'22 sessions'**
  String get sessions22;

  /// No description provided for @sessions26.
  ///
  /// In en, this message translates to:
  /// **'26 sessions'**
  String get sessions26;

  /// No description provided for @signalFound.
  ///
  /// In en, this message translates to:
  /// **'Signal found'**
  String get signalFound;

  /// No description provided for @queuedCheckinExpiry.
  ///
  /// In en, this message translates to:
  /// **'Your check-in is saved on this phone. It can sync within 14 days.'**
  String get queuedCheckinExpiry;

  /// No description provided for @notMarked.
  ///
  /// In en, this message translates to:
  /// **'Not marked'**
  String get notMarked;

  /// No description provided for @expiredAttendanceLine.
  ///
  /// In en, this message translates to:
  /// **'1 check-in expired before it synced: Fluid Mechanics, 3 Nov.'**
  String get expiredAttendanceLine;

  /// No description provided for @syncNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'Syncing needs internet.'**
  String get syncNeedsInternet;

  /// No description provided for @phoneLockConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Nothing is saved until you confirm.'**
  String get phoneLockConfirmation;

  /// No description provided for @pdfShareUnavailable.
  ///
  /// In en, this message translates to:
  /// **'PDF sharing is not connected yet.'**
  String get pdfShareUnavailable;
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
