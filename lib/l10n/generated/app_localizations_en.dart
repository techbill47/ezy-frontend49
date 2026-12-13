// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'EZY';

  @override
  String get bootstrapError => 'EZY could not load its startup settings.';

  @override
  String get brandByTekcon => 'BY TEKCON';

  @override
  String get tekconWordmark => 'tekcon';

  @override
  String get splashTagline => 'Attendance, made simpler.';

  @override
  String get onboardingTitleOne => 'Attendance, without the paperwork';

  @override
  String get onboardingBodyOne =>
      'Check in to your classes with a quick Bluetooth signal and a confirmation on your phone.';

  @override
  String get onboardingTitleTwo => 'Ready when the network is not';

  @override
  String get onboardingBodyTwo =>
      'Your confirmed check-ins stay safely on your phone until they can sync.';

  @override
  String get onboardingTitleThree => 'One account, two views';

  @override
  String get onboardingBodyThree =>
      'Students and coordinators use the same account, with the right tools when they need them.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get signIn => 'Sign in';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in with your matricule and 4-digit PIN.';

  @override
  String get matricule => 'Matricule';

  @override
  String get matriculeHint => 'e.g. UBa24E0001';

  @override
  String get pin => '4-digit PIN';

  @override
  String get pinHint => 'Enter your PIN';

  @override
  String get forgotPin => 'Forgot PIN? Ask your class coordinator to reset it.';

  @override
  String get loginButton => 'Sign in';

  @override
  String get noAccount => 'New to EZY?';

  @override
  String get createAccount => 'Create a student account';

  @override
  String get loginNeedsInternet => 'Signing in needs an internet connection.';

  @override
  String get loginNotConnected => 'The login service is not connected yet.';

  @override
  String get invalidMatricule => 'Enter your matricule.';

  @override
  String get invalidPin => 'Enter your 4-digit PIN.';

  @override
  String get consentTitle => 'Your information, handled clearly';

  @override
  String get consentBody =>
      'Before registration opens, EZY will explain what information it collects, why it is needed, how long it is kept, and link to the privacy policy.';

  @override
  String get consentAcknowledgement =>
      'You will review and agree to the full consent notice before entering account details.';

  @override
  String get continueToRegistration => 'Continue';

  @override
  String get registrationNotConnected =>
      'Registration options need an internet connection and the school service is not connected yet.';

  @override
  String get offlineLabel => 'You\'re offline';

  @override
  String get onlineLabel => 'Connected';

  @override
  String get loadingTitle => 'Loading';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get emptyTitle => 'Nothing here yet';

  @override
  String get retry => 'Try again';

  @override
  String get back => 'Back';

  @override
  String get languageNote => 'English';

  @override
  String get onboardingPageOne => 'Attendance';

  @override
  String get onboardingPageTwo => 'Offline-ready';

  @override
  String get onboardingPageThree => 'One account';

  @override
  String get registrationSchoolTitle => 'Where do you study?';

  @override
  String get registrationSchoolSubtitle =>
      'This helps us find the right classes.';

  @override
  String get registrationStep1 => 'Step 1 of 3';

  @override
  String get registrationStep2 => 'Step 2 of 3';

  @override
  String get registrationStep3 => 'Step 3 of 3';

  @override
  String get school => 'School';

  @override
  String get schoolSample => 'NAHPI, University of Bamenda';

  @override
  String get department => 'Department';

  @override
  String get departmentSample => 'Mechanical Engineering';

  @override
  String get level => 'Level';

  @override
  String get selectLevel => 'Select your level';

  @override
  String get yearOne => 'Year 1';

  @override
  String get yearTwo => 'Year 2';

  @override
  String get yearThree => 'Year 3';

  @override
  String get yearFour => 'Year 4';

  @override
  String get registrationDetailsTitle => 'Your details';

  @override
  String get registrationDetailsSubtitle =>
      'Enter your details exactly as they appear on your school record.';

  @override
  String get fullName => 'Full name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get phoneNumberHint => '+237 6XX XXX XXX';

  @override
  String get confirmPin => 'Confirm PIN';

  @override
  String get confirmPinHint => 'Enter your PIN again';

  @override
  String get enterYourMatricule => 'Enter your matricule';

  @override
  String get registrationContinue => 'Continue';

  @override
  String get createAccountAction => 'Create account';

  @override
  String get invalidName => 'Enter your full name.';

  @override
  String get invalidPhone => 'Enter a valid phone number.';

  @override
  String get pinMismatch => 'The PINs do not match.';

  @override
  String get matriculePatternHint =>
      'Use your school matricule, for example UBa24E0123.';

  @override
  String get registrationNeedsInternet =>
      'Registration needs an internet connection.';

  @override
  String get facePhotoTitle => 'Take a face photo';

  @override
  String get facePhotoSubtitle =>
      'Face only, so your coordinator can recognise you.';

  @override
  String get facePhotoGuidance => 'Look straight at the camera in good light.';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get skipPhoto => 'Skip for now';

  @override
  String get cameraNotConnected => 'Camera setup is not connected yet.';

  @override
  String get privacyPointName => 'Name and matricule';

  @override
  String get privacyPointNameDetail => 'To identify your account';

  @override
  String get privacyPointPhone => 'Phone number';

  @override
  String get privacyPointPhoneDetail => 'To reach you about your account';

  @override
  String get privacyPointPhoto => 'Face photo';

  @override
  String get privacyPointPhotoDetail =>
      'To help your coordinator confirm your identity';

  @override
  String get privacyPointAttendance => 'Attendance records';

  @override
  String get privacyPointAttendanceDetail => 'To record your class attendance';

  @override
  String get privacyPolicyLink => 'Read EZY’s privacy policy';

  @override
  String get privacyPolicyUnavailable =>
      'The privacy policy must be published before registration opens.';

  @override
  String get agreeAndCreateAccount => 'Agree and create account';

  @override
  String get thisIsNotMeTitle => 'This matricule is already taken';

  @override
  String get thisIsNotMeBody =>
      'If this is your matricule and you did not register it, report this. Your account will be locked until we look into it.';

  @override
  String get reportThis => 'Report this';

  @override
  String get reportMessage => 'Message (optional)';

  @override
  String get goBack => 'Go back';

  @override
  String get reportNotMeNeedsInternet =>
      'This report needs an internet connection.';

  @override
  String get accountLockedTitle => 'Account locked';

  @override
  String get accountLockedBody =>
      'Too many wrong PINs. You can try again when the timer ends.';

  @override
  String get deviceNotAllowedTitle =>
      'This phone is not linked to your account';

  @override
  String get deviceNotAllowedBody =>
      'Your account is already linked to another phone. Ask your class coordinator to reset your PIN before signing in on this phone.';

  @override
  String get retryIn => 'Try again in';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get setNewPinTitle => 'Set your new PIN';

  @override
  String get temporaryPin => 'Temporary PIN';

  @override
  String get newPin => 'New PIN';

  @override
  String get savePin => 'Save PIN';

  @override
  String get pinResetNeedsInternet =>
      'Changing your PIN needs an internet connection.';

  @override
  String get forgotPinResetHint =>
      'Don’t want to wait? Ask your class coordinator to reset your PIN.';

  @override
  String get updateAvailable => 'New version available';

  @override
  String get updateAction => 'Update';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get a11yOnboardingPage => 'Onboarding page';
}
