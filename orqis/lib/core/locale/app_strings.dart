import 'package:flutter/material.dart';
import 'package:orqis/core/locale/locale_controller.dart';

/// Central string table for English and Hindi.
/// Usage: final s = AppStrings.of(context);
class AppStrings {
  final bool _isHindi;
  const AppStrings._(this._isHindi);

  static AppStrings of(BuildContext context) {
    final locale = LocaleScope.maybeOf(context)?.value ?? const Locale('en');
    return AppStrings._(locale.languageCode == 'hi');
  }

  // ── Navigation ──────────────────────────────────────────────────────────
  String get navHome => _isHindi ? 'होम' : 'Home';
  String get navBlogs => _isHindi ? 'ब्लॉग' : 'Blogs';
  String get navHistory => _isHindi ? 'इतिहास' : 'History';
  String get navProfile => _isHindi ? 'प्रोफ़ाइल' : 'Profile';

  // ── Welcome Screen ───────────────────────────────────────────────────────
  String get welcomeTitle => _isHindi ? 'Orqis में आपका स्वागत है' : 'Welcome to Orqis';
  String get createAccount => _isHindi ? 'खाता बनाएँ' : 'Create Account';
  String get signIn => _isHindi ? 'साइन इन करें' : 'Sign In';
  String get orContinueWith => _isHindi ? 'या जारी रखें' : 'OR CONTINUE WITH';
  String get continueWithGoogle => _isHindi ? 'Google से जारी रखें' : 'Continue with Google';
  String get aboutOrqis => _isHindi ? 'ORQIS के बारे में' : 'About ORQIS';
  String get aboutOrqisBody =>
      _isHindi
          ? 'ORQIS एक क्लिनिकल-ग्रेड मौखिक स्वास्थ्य निगरानी प्लेटफ़ॉर्म है।'
          : 'ORQIS is a clinical-grade oral health monitoring platform. '
              'Sign in or create an account to start scanning, analyzing, and managing your oral assessments.';
  String get gotIt => _isHindi ? 'समझ गया' : 'Got it';

  // ── Login Screen ─────────────────────────────────────────────────────────
  String get loginHeading => _isHindi ? 'वापसी पर स्वागत है' : 'Welcome back';
  String get loginSubheading =>
      _isHindi ? 'Orqis में जारी रखने के लिए साइन इन करें।' : 'Sign in to continue to Orqis.';
  String get emailOrUserId => _isHindi ? 'ईमेल या यूज़र ID' : 'Email or User ID';
  String get password => _isHindi ? 'पासवर्ड' : 'Password';
  String get forgotPassword => _isHindi ? 'पासवर्ड भूल गए?' : 'Forgot password?';
  String get noAccount => _isHindi ? 'खाता नहीं है? ' : "Don't have an account? ";
  String get createAccountLink => _isHindi ? 'खाता बनाएँ' : 'Create account';
  String get resetPassword => _isHindi ? 'पासवर्ड रीसेट करें' : 'Reset Password';
  String get resetPasswordBody =>
      _isHindi
          ? 'एक सुरक्षित रिकवरी लिंक आपके ईमेल पर भेजा जाएगा।'
          : 'A secure recovery link will be dispatched to your registered email address.';
  String get sendLink => _isHindi ? 'लिंक भेजें' : 'Send Link';
  String get cancel => _isHindi ? 'रद्द करें' : 'Cancel';
  String get recoverySent => _isHindi ? 'रिकवरी लिंक भेज दिया गया।' : 'Recovery link sent successfully.';
  String get yourSpaceStartsHere => _isHindi ? 'आपकी यात्रा यहाँ शुरू होती है।' : 'Your space starts here.';
  String get orLabel => 'OR';
  String get signInButton => _isHindi ? 'साइन इन करें' : 'Sign In';
  String get emailRequired => _isHindi ? 'कृपया ईमेल या यूज़र ID दर्ज करें' : 'Please enter your email or user ID';
  String get passwordRequired => _isHindi ? 'कृपया पासवर्ड दर्ज करें' : 'Please enter your password';
  String get helpLoginHint =>
      _isHindi ? 'अपनी साख दर्ज करें या Google से जारी रखें।' : 'Enter your credentials or continue with Google.';

  // ── Create Account Screen ────────────────────────────────────────────────
  String get createAccountHeading => _isHindi ? 'अपना खाता बनाएँ' : 'Create your account';
  String get createAccountSubheading => _isHindi ? 'Orqis की यात्रा शुरू करें।' : 'Start your Orqis journey.';
  String get fullName => _isHindi ? 'पूरा नाम' : 'Full Name';
  String get fullNameRequired => _isHindi ? 'कृपया अपना पूरा नाम दर्ज करें' : 'Please enter your full name';
  String get confirmPassword => _isHindi ? 'पासवर्ड की पुष्टि करें' : 'Confirm Password';
  String get reenterPassword => _isHindi ? 'पासवर्ड दोबारा दर्ज करें' : 'Re-enter password';
  String get passwordsDoNotMatch => _isHindi ? 'पासवर्ड मेल नहीं खाते' : 'Passwords do not match';
  String get passwordMinLength => _isHindi ? 'पासवर्ड कम से कम 6 अक्षर का होना चाहिए' : 'Password must be at least 6 characters';
  String get confirmRequired => _isHindi ? 'कृपया पासवर्ड दोबारा दर्ज करें' : 'Please re-enter your password';
  String get alreadyHaveAccount => _isHindi ? 'पहले से खाता है? ' : 'Already have an account? ';
  String get helpRegisterHint =>
      _isHindi ? 'खाता पंजीकृत करने के लिए सभी फ़ील्ड भरें।' : 'Fill all fields to register your account.';
  String get minimum8Chars => _isHindi ? 'न्यूनतम 8 अक्षर' : 'Minimum 8 characters';

  // ── Home Screen ──────────────────────────────────────────────────────────
  String get greetingMorning => _isHindi ? 'सुप्रभात, Alex' : 'Good morning, Alex';
  String get greetingSubtext =>
      _isHindi ? 'आज अपने स्वास्थ्य मार्करों को ट्रैक करें।' : 'Track and assess your health markers today.';
  String get startNewAssessment => _isHindi ? 'नई जाँच शुरू करें' : 'Start a New Assessment';
  String get scanPrecision => _isHindi ? 'सटीकता के साथ स्कैन और विश्लेषण करें।' : 'Quickly scan and analyze with precision.';
  String get takePhoto => _isHindi ? 'फ़ोटो लें' : 'Take a Photo';
  String get uploadImage => _isHindi ? 'छवि अपलोड करें' : 'Upload Image';
  String get openingGallery => _isHindi ? 'गैलरी खुल रही है...' : 'Opening gallery...';
  String get totalScans => _isHindi ? 'कुल स्कैन' : 'Total Scans';
  String get lowRisk => _isHindi ? 'कम जोखिम' : 'Low Risk';
  String get monitored => _isHindi ? 'निगरानी में' : 'Monitored';
  String get recentAssessments => _isHindi ? 'हाल की जाँचें' : 'Recent Assessments';
  String get viewAll => _isHindi ? 'सभी देखें' : 'View All';
  String get noRecentAssessments =>
      _isHindi
          ? 'कोई हाल की जाँच नहीं। शुरू करने के लिए फ़ोटो लें।'
          : 'No recent assessments. Take a photo to get started.';
  String get couldNotLoadAssessments =>
      _isHindi ? 'हाल की जाँचें लोड नहीं हो सकीं।' : 'Could not load recent assessments.';
  String get retry => _isHindi ? 'पुनः प्रयास' : 'Retry';
  String get noNewNotifications => _isHindi ? 'कोई नई सूचना नहीं' : 'No new notifications';

  // ── History Screen ───────────────────────────────────────────────────────
  String get assessmentHistory => _isHindi ? 'जाँच इतिहास' : 'Assessment History';
  String get searchAssessments => _isHindi ? 'जाँचें खोजें...' : 'Search assessments...';
  String get filterAll => _isHindi ? 'सभी इतिहास' : 'All History';
  String get filterLowRisk => _isHindi ? 'कम जोखिम' : 'Low Risk';
  String get filterModerate => _isHindi ? 'मध्यम' : 'Moderate';
  String get filterHighRisk => _isHindi ? 'उच्च जोखिम' : 'High Risk';
  String get noHistoryFound => _isHindi ? 'कोई जाँच नहीं मिली।' : 'No assessments found.';
  String get noHistoryYet =>
      _isHindi
          ? 'अभी तक कोई जाँच नहीं। पहली स्कैन करें।'
          : 'No assessments yet. Take your first scan.';
  String get couldNotLoadHistory => _isHindi ? 'इतिहास लोड नहीं हो सका।' : 'Could not load history.';

  // ── Settings Screen ──────────────────────────────────────────────────────
  String get profile => _isHindi ? 'प्रोफ़ाइल' : 'Profile';
  String get personalInformation => _isHindi ? 'व्यक्तिगत जानकारी' : 'Personal Information';
  String get language => _isHindi ? 'भाषा' : 'Language';
  String get selectLanguage => _isHindi ? 'भाषा चुनें' : 'Select Language';
  String get privacySecurity => _isHindi ? 'गोपनीयता और सुरक्षा' : 'Privacy & Security';
  String get abhaId => _isHindi ? 'ABHA ID' : 'ABHA ID';
  String get connected => _isHindi ? 'जुड़ा हुआ' : 'Connected';
  String get notifications => _isHindi ? 'सूचनाएँ' : 'Notifications';
  String get appVersion => 'ORQIS v1.0.0 (Build 1)';
  String get logOut => _isHindi ? 'लॉग आउट' : 'Log Out';
  String get logOutConfirmTitle => _isHindi ? 'लॉग आउट?' : 'Log Out?';
  String get logOutConfirmBody => _isHindi ? 'क्या आप ORQIS से लॉग आउट करना चाहते हैं?' : 'Are you sure you want to log out of ORQIS?';
  String get loggedOutSuccess => _isHindi ? 'सफलतापूर्वक लॉग आउट किया।' : 'Logged out successfully';
  String get patient => _isHindi ? 'मरीज़' : 'Patient';
  String get couldNotLoadSettings => _isHindi ? 'सेटिंग्स लोड नहीं हो सकीं' : 'Could Not Load Settings';
  String get settingsLoadError =>
      _isHindi
          ? 'प्रोफ़ाइल सेटिंग्स लोड करने में समस्या आई। कृपया पुनः प्रयास करें।'
          : 'There was a problem loading your profile settings. Please try again.';

  // ── Camera Screen ────────────────────────────────────────────────────────
  String get cameraTitle => _isHindi ? 'कैमरा स्कैन' : 'Camera Scan';
  String get cameraError => _isHindi ? 'कैमरा त्रुटि' : 'Camera Error';
  String get cameraUnavailable => _isHindi ? 'कैमरा उपलब्ध नहीं है' : 'Camera Unavailable';
  String get cameraUnavailableDesc =>
      _isHindi
          ? 'कैमरा शुरू नहीं हो सका। आप एक छवि चुन सकते हैं या सैंपल स्कैन का उपयोग कर सकते हैं।'
          : 'Camera could not be started. You can select an image or use a sample scan.';
  String get positionInFrame => _isHindi ? 'क्षेत्र को फ़्रेम के अंदर रखें' : 'Position the area inside the frame';
  String get goodLighting => _isHindi ? 'विश्लेषण के लिए अच्छी रोशनी सुनिश्चित करें' : 'Ensure good lighting for analysis';
  String get captureError => _isHindi ? 'छवि कैप्चर करने में विफल' : 'Failed to capture image';
  String get uploadFromDevice => _isHindi ? 'डिवाइस से छवि चुनें' : 'Choose Image from Device';
  String get useSampleScan => _isHindi ? 'सैंपल स्कैन का उपयोग करें' : 'Use Sample Scan';
  String get selectImage => _isHindi ? 'छवि चुनें' : 'Select Image';
  String get webCameraNotSupported => _isHindi ? 'कैमरा वेब पर उपलब्ध नहीं है।' : 'Camera is not available on web.';
  String get webUploadHint => _isHindi ? 'जारी रखने के लिए एक छवि अपलोड करें या सैंपल स्कैन चुनें।' : 'Upload an image or use a sample scan to continue.';

  // ── Preview Screen ───────────────────────────────────────────────────────
  String get preview => _isHindi ? 'पूर्वावलोकन' : 'Preview';
  String get looksGood => _isHindi ? 'अच्छा दिखता है' : 'Looks good';
  String get retake => _isHindi ? 'फिर से लें' : 'Retake';
  String get useThisImage => _isHindi ? 'यह छवि उपयोग करें' : 'Use This Image';
  String get imageIsClear => _isHindi ? 'छवि स्पष्ट है' : 'Image is clear';
  String get imageClearHint =>
      _isHindi
          ? 'आगे बढ़ने से पहले सुनिश्चित करें कि सभी विवरण दृश्यमान और स्पष्ट हैं।'
          : 'Make sure all details are visible and in focus before proceeding.';
  String get noImageAvailable => _isHindi ? 'कोई छवि उपलब्ध नहीं' : 'No image available';

  // ── Analyzing Screen ─────────────────────────────────────────────────────
  String get analyzing => _isHindi ? 'विश्लेषण हो रहा है...' : 'Analyzing...';
  String get analyzingSubtext =>
      _isHindi ? 'कृपया प्रतीक्षा करें जबकि हम आपकी छवि का विश्लेषण करते हैं।' : 'Please wait while we analyze your image.';
  String get analysisFailed => _isHindi ? 'विश्लेषण विफल रहा' : 'Analysis Failed';
  String get analysisFailedSub =>
      _isHindi ? 'आपकी छवि को प्रोसेस करने में समस्या आई।' : 'There was an issue processing your image.';

  // ── Result Screen ────────────────────────────────────────────────────────
  String get assessment => _isHindi ? 'जाँच' : 'Assessment';
  String get assessmentResult => _isHindi ? 'जाँच परिणाम' : 'Assessment Result';
  String get riskLevel => _isHindi ? 'जोखिम स्तर' : 'Risk Level';
  String get details => _isHindi ? 'विवरण' : 'Details';
  String get newAssessment => _isHindi ? 'नई जाँच' : 'New Assessment';
  String get backToHome => _isHindi ? 'होम पर वापस' : 'Back to Home';
  String get moderateRisk => _isHindi ? 'मध्यम जोखिम' : 'Moderate Risk';
  String get highRisk => _isHindi ? 'उच्च जोखिम' : 'High Risk';
  String get noAssessmentsFound => _isHindi ? 'कोई जाँच नहीं मिली' : 'No Assessments Found';
  String get noAssessmentsFoundSub =>
      _isHindi
          ? 'आपके द्वारा की गई जाँचें यहाँ दिखाई देंगी।'
          : 'Your scan results will appear here once you complete an assessment.';
  String get saveChanges => _isHindi ? 'परिवर्तन सहेजें' : 'Save Changes';
  String get changesSaved => _isHindi ? 'परिवर्तन सफलतापूर्वक सहेजे गए।' : 'Changes saved successfully.';
  String get backTooltip => _isHindi ? 'पीछे' : 'Back';
  String get helpTooltip => _isHindi ? 'सहायता' : 'Help';
  String get createAccountBtn => _isHindi ? 'खाता बनाएँ' : 'Create Account';

  // ── Auth Shared Widgets ──────────────────────────────────────────────────
  String get encrypted256Bit => _isHindi ? '256–बिट एन्क्रिप्टेड  ·  गोपनीयता प्रथम' : '256–BIT ENCRYPTED  ·  PRIVACY FIRST';
  String get systemStatusSecure => _isHindi ? 'सिस्टम स्थिति: सुरक्षित' : 'SYSTEM STATUS: SECURE';
  String get termsAndPrivacy => _isHindi ? 'प्रोटोकॉल की शर्तें  ·  गोपनीयता आर्किटेक्चर' : 'Terms of Protocol  ·  Privacy Architecture';
  String get secureHealthTech => _isHindi ? 'सुरक्षित स्वास्थ्य प्रौद्योगिकी' : 'SECURE HEALTH TECHNOLOGY';

  // ── Personal Info Screen ─────────────────────────────────────────────────
  String get emailAddress => _isHindi ? 'ईमेल पता' : 'Email Address';
  String get phoneNumber => _isHindi ? 'फ़ोन नंबर' : 'Phone Number';
  String get dateOfBirth => _isHindi ? 'जन्म तिथि' : 'Date of Birth';
  String get bloodGroup => _isHindi ? 'रक्त समूह' : 'Blood Group';
  String get emergencyContact => _isHindi ? 'आपातकालीन संपर्क' : 'Emergency Contact';
  String get personalInfoUpdated => _isHindi ? 'व्यक्तिगत जानकारी सफलतापूर्वक अपडेट की गई' : 'Personal information updated successfully';

  // ── ABHA ID Screen ───────────────────────────────────────────────────────
  String get abhaCard => _isHindi ? 'ABHA कार्ड' : 'ABHA CARD';
  String get nhaTitle => _isHindi ? 'राष्ट्रीय स्वास्थ्य प्राधिकरण' : 'National Health Authority';
  String get activeStatus => _isHindi ? 'सक्रिय' : 'ACTIVE';
  String get abhaNumber => _isHindi ? 'ABHA संख्या' : 'ABHA Number';
  String get abhaAddress => _isHindi ? 'ABHA पता' : 'ABHA Address';
  String get genderMale => _isHindi ? 'लिंग: पुरुष' : 'Gender: Male';
  String get dobLabel => _isHindi ? 'जन्म तिथि: 14/08/1992' : 'DOB: 14/08/1992';
  String get mobileLabel => _isHindi ? 'मोबाइल: ******4210' : 'Mobile: ******4210';
  String get connectedHealthRecords => _isHindi ? 'जुड़े हुए स्वास्थ्य रिकॉर्ड' : 'Connected Health Records';
  String get connectedRecordsDesc =>
      _isHindi
          ? 'इन सत्यापित स्वास्थ्य सुविधाओं से आपके मेडिकल रिकॉर्ड आपके ABHA प्रोफ़ाइल से स्वचालित रूप से जुड़े हुए हैं।'
          : 'Your medical records from these verified healthcare facilities are automatically linked to your ABHA profile.';
  String get shareAbhaCard => _isHindi ? 'ABHA कार्ड साझा करें' : 'Share ABHA Card';
  String get unlinkAbhaAccount => _isHindi ? 'ABHA खाता अनलिंक करें' : 'Unlink ABHA Account';
  String get abhaCardReady => _isHindi ? 'ABHA कार्ड साझा करने या प्रिंट करने के लिए तैयार है' : 'ABHA Card ready to share or print';
  String get unlinkDialogTitle => _isHindi ? 'ABHA खाता अनलिंक करें?' : 'Unlink ABHA Account?';
  String get unlinkDialogBody =>
      _isHindi
          ? 'अपने ABHA ID को अनलिंक करने से आपके जुड़े स्वास्थ्य रिकॉर्ड के साथ स्वचालित सिंक बंद हो जाएगा।'
          : 'Unlinking your ABHA ID will stop automatic synchronisation with your connected health records.';
  String get unlinkConfirm => _isHindi ? 'अनलिंक करें' : 'Unlink';
  String get abhaUnlinked => _isHindi ? 'ABHA खाता अनलिंक किया गया' : 'ABHA account unlinked';
  String get synced2DaysAgo => _isHindi ? '2 दिन पहले सिंक हुआ' : 'Synced 2 days ago';
  String get synced1WeekAgo => _isHindi ? '1 सप्ताह पहले सिंक हुआ' : 'Synced 1 week ago';
  String get synced1MonthAgo => _isHindi ? '1 महीने पहले सिंक हुआ' : 'Synced 1 month ago';

  // ── Privacy & Security Screen ────────────────────────────────────────────
  String get privacyAndSecurity => _isHindi ? 'गोपनीयता और सुरक्षा' : 'Privacy & Security';
  String get accountSecurity => _isHindi ? 'खाता सुरक्षा' : 'Account Security';
  String get biometricLock => _isHindi ? 'बायोमेट्रिक लॉक' : 'Biometric Lock';
  String get biometricSubtitle => _isHindi ? 'ऐप खोलने के लिए फेस आईडी / फिंगरप्रिंट आवश्यक' : 'Require Face ID / Fingerprint to open app';
  String get twoFactorAuth => _isHindi ? 'दो-चरणीय प्रमाणीकरण' : 'Two-Factor Authentication';
  String get twoFactorSubtitle => _isHindi ? 'एसएमएस के माध्यम से सक्षम (+91 ******4210)' : 'Enabled via SMS (+91 ******4210)';
  String get statusOn => _isHindi ? 'चालू' : 'ON';
  String get changeAppPin => _isHindi ? 'ऐप पिन बदलें' : 'Change App PIN';
  String get pinSubtitle => _isHindi ? 'त्वरित अनलॉक के लिए 4-अंकीय पासकोड' : '4-digit passcode for quick unlock';
  String get dataAndPrivacy => _isHindi ? 'डेटा और गोपनीयता' : 'Data & Privacy';
  String get encryptedCloudBackup => _isHindi ? 'एन्क्रिप्टेड क्लाउड बैकअप' : 'Encrypted Cloud Backup';
  String get cloudBackupSubtitle => _isHindi ? 'एंड-टू-एंड एन्क्रिप्शन के साथ मूल्यांकन इतिहास का बैकअप लें' : 'Back up assessment history with end-to-end encryption';
  String get researchAnalytics => _isHindi ? 'अनाम शोध एनालिटिक्स' : 'Anonymous Research Analytics';
  String get researchAnalyticsSubtitle =>
      _isHindi ? 'पहचान रहित डेटा साझा करके डायग्नोस्टिक मॉडल को बेहतर बनाने में मदद करें' : 'Help improve diagnostic models by sharing de-identified data';
  String get exportHealthData => _isHindi ? 'मेरा स्वास्थ्य डेटा निर्यात करें' : 'Export My Health Data';
  String get exportDataSubtitle => _isHindi ? 'सभी स्कैन परिणामों की एक प्रति डाउनलोड करें (PDF / JSON)' : 'Download a copy of all scan results (PDF / JSON)';
  String get preparingDataArchive => _isHindi ? 'आपका स्वास्थ्य डेटा संग्रह तैयार किया जा रहा है...' : 'Preparing your health data archive...';
  String get dangerZone => _isHindi ? 'खतरा क्षेत्र' : 'Danger Zone';
  String get clearCache => _isHindi ? 'कैश और अस्थायी छवियां साफ़ करें' : 'Clear Cache & Temp Images';
  String get clearCacheSubtitle => _isHindi ? 'इतिहास हटाए बिना स्थानीय डिवाइस स्टोरेज खाली करें' : 'Frees up local device storage without deleting history';
  String get cacheCleared => _isHindi ? 'स्थानीय कैश साफ़ किया गया (12.4 MB खाली हुआ)' : 'Local cache cleared (12.4 MB freed)';
  String get deleteAccount => _isHindi ? 'खाता और डेटा हटाएं' : 'Delete Account & Data';
  String get deleteAccountSubtitle => _isHindi ? 'स्थायी रूप से अपना खाता और सभी मूल्यांकन रिकॉर्ड हटाएं' : 'Permanently remove your account and all assessment records';
  String get deleteAccountDialogTitle => _isHindi ? 'खाता हटाएं?' : 'Delete Account?';
  String get deleteAccountDialogBody =>
      _isHindi
          ? 'यह कार्रवाई अपरिवर्तनीय है। आपका सभी व्यक्तिगत डेटा, स्कैन छवियां और मूल्यांकन रिकॉर्ड स्थायी रूप से मिटा दिए जाएंगे।'
          : 'This action is irreversible. All your personal data, scan images, and assessment records will be permanently erased.';
  String get deletePermanently => _isHindi ? 'स्थायी रूप से हटाएं' : 'Delete Permanently';
  String get accountDeletionRequested => _isHindi ? 'खाता हटाने का अनुरोध भेजा गया' : 'Account deletion requested';
}
