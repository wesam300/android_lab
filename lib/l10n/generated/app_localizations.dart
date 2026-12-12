import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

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
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Android Labs Hub'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Five Android labs, one modern Flutter app'**
  String get appTagline;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Labs'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open a lab. Every card maps an Android concept to its Flutter counterpart.'**
  String get homeSubtitle;

  /// No description provided for @lab3Title.
  ///
  /// In en, this message translates to:
  /// **'Lab 3 · Fragments'**
  String get lab3Title;

  /// No description provided for @lab3CardDesc.
  ///
  /// In en, this message translates to:
  /// **'Three fragments that switch inside one screen.'**
  String get lab3CardDesc;

  /// No description provided for @lab4Title.
  ///
  /// In en, this message translates to:
  /// **'Lab 4 · Intent Extras'**
  String get lab4Title;

  /// No description provided for @lab4CardDesc.
  ///
  /// In en, this message translates to:
  /// **'Two screens that pass data back and forth.'**
  String get lab4CardDesc;

  /// No description provided for @lab5Title.
  ///
  /// In en, this message translates to:
  /// **'Lab 5 · Files & SharedPreferences'**
  String get lab5Title;

  /// No description provided for @lab5CardDesc.
  ///
  /// In en, this message translates to:
  /// **'Read and write a file, then persist key-value data.'**
  String get lab5CardDesc;

  /// No description provided for @lab6Title.
  ///
  /// In en, this message translates to:
  /// **'Lab 6 · SQLite'**
  String get lab6Title;

  /// No description provided for @lab6CardDesc.
  ///
  /// In en, this message translates to:
  /// **'A password-protected database list with CRUD.'**
  String get lab6CardDesc;

  /// No description provided for @lab2Title.
  ///
  /// In en, this message translates to:
  /// **'Lab 2 · Login'**
  String get lab2Title;

  /// No description provided for @lab2CardDesc.
  ///
  /// In en, this message translates to:
  /// **'Three attempts to sign in — then the entrance locks.'**
  String get lab2CardDesc;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @emptyState.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get emptyState;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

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

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong: {error}'**
  String errorGeneric(String error);

  /// No description provided for @study.
  ///
  /// In en, this message translates to:
  /// **'Self-Test'**
  String get study;

  /// No description provided for @conceptMapping.
  ///
  /// In en, this message translates to:
  /// **'Concept Mapping'**
  String get conceptMapping;

  /// No description provided for @showConcepts.
  ///
  /// In en, this message translates to:
  /// **'Show the Android → Flutter mapping'**
  String get showConcepts;

  /// No description provided for @hideConcepts.
  ///
  /// In en, this message translates to:
  /// **'Hide the mapping'**
  String get hideConcepts;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter the password to continue'**
  String get enterPassword;

  /// No description provided for @wrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong password. Please try again.'**
  String get wrongPassword;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @lock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get lock;

  /// No description provided for @lockAgain.
  ///
  /// In en, this message translates to:
  /// **'Lock again'**
  String get lockAgain;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm the new password'**
  String get confirmPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'The two new passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully.'**
  String get passwordChanged;

  /// No description provided for @passwordDefaultHint.
  ///
  /// In en, this message translates to:
  /// **'Default password: admin'**
  String get passwordDefaultHint;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'The new password cannot be empty.'**
  String get passwordEmpty;

  /// No description provided for @studentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Group students'**
  String get studentsLabel;

  /// No description provided for @groupNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Group number'**
  String get groupNumberLabel;

  /// No description provided for @githubRepo.
  ///
  /// In en, this message translates to:
  /// **'Open GitHub Repo'**
  String get githubRepo;

  /// No description provided for @githubInvalid.
  ///
  /// In en, this message translates to:
  /// **'The GitHub URL in Settings is not valid.'**
  String get githubInvalid;

  /// No description provided for @screenshotProtection.
  ///
  /// In en, this message translates to:
  /// **'Screenshot protection (FLAG_SECURE)'**
  String get screenshotProtection;

  /// No description provided for @secureOn.
  ///
  /// In en, this message translates to:
  /// **'Screenshots are blocked by FLAG_SECURE.'**
  String get secureOn;

  /// No description provided for @secureOff.
  ///
  /// In en, this message translates to:
  /// **'Screenshot protection is off.'**
  String get secureOff;

  /// No description provided for @secureUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Screenshot protection is only available on Android.'**
  String get secureUnavailable;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'These values replace strings.xml defaults and persist across restarts.'**
  String get settingsSubtitle;

  /// No description provided for @settingsStudents.
  ///
  /// In en, this message translates to:
  /// **'Students (comma separated)'**
  String get settingsStudents;

  /// No description provided for @settingsStudentsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ali, Sara, Omar'**
  String get settingsStudentsHint;

  /// No description provided for @settingsGroup.
  ///
  /// In en, this message translates to:
  /// **'Group number'**
  String get settingsGroup;

  /// No description provided for @settingsGithub.
  ///
  /// In en, this message translates to:
  /// **'GitHub repository URL'**
  String get settingsGithub;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device default'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEn;

  /// No description provided for @settingsLanguageRu.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get settingsLanguageRu;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved.'**
  String get settingsSaved;

  /// No description provided for @settingsInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid https:// URL.'**
  String get settingsInvalidUrl;

  /// No description provided for @settingsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get settingsReset;

  /// No description provided for @lab2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Activity ↔ route'**
  String get lab2Subtitle;

  /// No description provided for @lab2Authorization.
  ///
  /// In en, this message translates to:
  /// **'Authorization'**
  String get lab2Authorization;

  /// No description provided for @lab2User.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get lab2User;

  /// No description provided for @lab2UserHint.
  ///
  /// In en, this message translates to:
  /// **'enter name'**
  String get lab2UserHint;

  /// No description provided for @lab2PasswordHint.
  ///
  /// In en, this message translates to:
  /// **'enter password'**
  String get lab2PasswordHint;

  /// No description provided for @lab2Login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get lab2Login;

  /// No description provided for @lab2AttemptsCount.
  ///
  /// In en, this message translates to:
  /// **'Attempts left: {count}'**
  String lab2AttemptsCount(int count);

  /// No description provided for @lab2WrongData.
  ///
  /// In en, this message translates to:
  /// **'Wrong data!'**
  String get lab2WrongData;

  /// No description provided for @lab2Blocked.
  ///
  /// In en, this message translates to:
  /// **'The entrance is blocked!!!'**
  String get lab2Blocked;

  /// No description provided for @lab2LoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Login completed!'**
  String get lab2LoggedIn;

  /// No description provided for @lab2Success.
  ///
  /// In en, this message translates to:
  /// **'You have successfully logged in!'**
  String get lab2Success;

  /// No description provided for @lab2SecondNote.
  ///
  /// In en, this message translates to:
  /// **'Android: this is the Second activity, opened by startActivity(intent) after a correct login.'**
  String get lab2SecondNote;

  /// No description provided for @lab2SecondDetail.
  ///
  /// In en, this message translates to:
  /// **'Android: MainActivity checks the login and password, then runs startActivity(Intent(this, Second::class.java)). Here the same jump is context.push(Routes.lab2Success), and the back button is finish().'**
  String get lab2SecondDetail;

  /// No description provided for @lab2Logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get lab2Logout;

  /// No description provided for @lab2CredentialsHint.
  ///
  /// In en, this message translates to:
  /// **'Demo credentials: admin / admin'**
  String get lab2CredentialsHint;

  /// No description provided for @lab3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Fragment ↔ Widget'**
  String get lab3Subtitle;

  /// No description provided for @lab3First.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get lab3First;

  /// No description provided for @lab3Second.
  ///
  /// In en, this message translates to:
  /// **'Second'**
  String get lab3Second;

  /// No description provided for @lab3Third.
  ///
  /// In en, this message translates to:
  /// **'Third'**
  String get lab3Third;

  /// No description provided for @lab3Toggle.
  ///
  /// In en, this message translates to:
  /// **'Toggle'**
  String get lab3Toggle;

  /// No description provided for @lab3Fragment1.
  ///
  /// In en, this message translates to:
  /// **'Fragment 1'**
  String get lab3Fragment1;

  /// No description provided for @lab3Fragment2.
  ///
  /// In en, this message translates to:
  /// **'Fragment 2'**
  String get lab3Fragment2;

  /// No description provided for @lab3Fragment3.
  ///
  /// In en, this message translates to:
  /// **'Fragment 3'**
  String get lab3Fragment3;

  /// No description provided for @lab3Fragment1Body.
  ///
  /// In en, this message translates to:
  /// **'The first fragment. In Android this view lives inside a FragmentContainerView.'**
  String get lab3Fragment1Body;

  /// No description provided for @lab3Fragment2Body.
  ///
  /// In en, this message translates to:
  /// **'The second fragment. Only one fragment is attached to the container at a time.'**
  String get lab3Fragment2Body;

  /// No description provided for @lab3Fragment3Body.
  ///
  /// In en, this message translates to:
  /// **'The third fragment. It shows the city of the campus — Saint Petersburg.'**
  String get lab3Fragment3Body;

  /// No description provided for @lab3CityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get lab3CityLabel;

  /// No description provided for @lab3CityName.
  ///
  /// In en, this message translates to:
  /// **'Saint Petersburg'**
  String get lab3CityName;

  /// No description provided for @lab3CityNote.
  ///
  /// In en, this message translates to:
  /// **'Okhta Mall, 4 floors · 259 access points'**
  String get lab3CityNote;

  /// No description provided for @lab3AndroidNote.
  ///
  /// In en, this message translates to:
  /// **'Android: three buttons call supportFragmentManager.commit \'{\' replace(R.id.container, fragment) \'}\'.'**
  String get lab3AndroidNote;

  /// No description provided for @lab3ToggleNote.
  ///
  /// In en, this message translates to:
  /// **'The Toggle button cycles through all three fragments with a single tap.'**
  String get lab3ToggleNote;

  /// No description provided for @conceptFragment.
  ///
  /// In en, this message translates to:
  /// **'Fragment → Widget'**
  String get conceptFragment;

  /// No description provided for @conceptFragmentDesc.
  ///
  /// In en, this message translates to:
  /// **'A Fragment is a reusable, self-contained part of the UI. In Flutter the same role belongs to a Widget that can be moved around the tree.'**
  String get conceptFragmentDesc;

  /// No description provided for @conceptContainer.
  ///
  /// In en, this message translates to:
  /// **'FragmentContainerView → AnimatedSwitcher'**
  String get conceptContainer;

  /// No description provided for @conceptContainerDesc.
  ///
  /// In en, this message translates to:
  /// **'FragmentContainerView is the host container that holds exactly one fragment. AnimatedSwitcher swaps the child widget and animates the transition.'**
  String get conceptContainerDesc;

  /// No description provided for @conceptCommit.
  ///
  /// In en, this message translates to:
  /// **'supportFragmentManager.commit \'{\' replace() \'}\' → setState'**
  String get conceptCommit;

  /// No description provided for @conceptCommitDesc.
  ///
  /// In en, this message translates to:
  /// **'commit() applies the fragment transaction. In Flutter you call setState (or a Riverpod provider) and the framework rebuilds the subtree.'**
  String get conceptCommitDesc;

  /// No description provided for @conceptFragmentState.
  ///
  /// In en, this message translates to:
  /// **'FragmentManager → state management'**
  String get conceptFragmentState;

  /// No description provided for @conceptFragmentStateDesc.
  ///
  /// In en, this message translates to:
  /// **'FragmentManager keeps the back stack of fragments. In Flutter Navigator, go_router or a Riverpod provider play that role.'**
  String get conceptFragmentStateDesc;

  /// No description provided for @lab4Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Intent ↔ Navigator arguments'**
  String get lab4Subtitle;

  /// No description provided for @lab4Screen1.
  ///
  /// In en, this message translates to:
  /// **'Screen 1'**
  String get lab4Screen1;

  /// No description provided for @lab4Screen2.
  ///
  /// In en, this message translates to:
  /// **'Screen 2'**
  String get lab4Screen2;

  /// No description provided for @lab4Screen3.
  ///
  /// In en, this message translates to:
  /// **'Screen 3'**
  String get lab4Screen3;

  /// No description provided for @lab4Field1.
  ///
  /// In en, this message translates to:
  /// **'First text (data from the Intent)'**
  String get lab4Field1;

  /// No description provided for @lab4Field2.
  ///
  /// In en, this message translates to:
  /// **'Second text (extra field required by the assignment)'**
  String get lab4Field2;

  /// No description provided for @lab4FieldCity.
  ///
  /// In en, this message translates to:
  /// **'City (sent to Screen 3)'**
  String get lab4FieldCity;

  /// No description provided for @lab4CityTitle.
  ///
  /// In en, this message translates to:
  /// **'City received'**
  String get lab4CityTitle;

  /// No description provided for @lab4CityName.
  ///
  /// In en, this message translates to:
  /// **'Saint Petersburg'**
  String get lab4CityName;

  /// No description provided for @lab4EmptyCity.
  ///
  /// In en, this message translates to:
  /// **'Type a city name before sending to Screen 3.'**
  String get lab4EmptyCity;

  /// No description provided for @lab4TargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Send the extras to:'**
  String get lab4TargetLabel;

  /// No description provided for @lab4SendTo3.
  ///
  /// In en, this message translates to:
  /// **'Send to Screen 3'**
  String get lab4SendTo3;

  /// No description provided for @lab4Send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get lab4Send;

  /// No description provided for @lab4SendBack.
  ///
  /// In en, this message translates to:
  /// **'Send back'**
  String get lab4SendBack;

  /// No description provided for @lab4Exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get lab4Exit;

  /// No description provided for @lab4ArgsLabel.
  ///
  /// In en, this message translates to:
  /// **'Intent Extras (route arguments)'**
  String get lab4ArgsLabel;

  /// No description provided for @lab4Received.
  ///
  /// In en, this message translates to:
  /// **'Received from Screen 1'**
  String get lab4Received;

  /// No description provided for @lab4Returned.
  ///
  /// In en, this message translates to:
  /// **'textFromAct2 · returned by Screen 2'**
  String get lab4Returned;

  /// No description provided for @lab4ReturnedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing returned yet — use the field below in Screen 2.'**
  String get lab4ReturnedEmpty;

  /// No description provided for @lab4FlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Data flow'**
  String get lab4FlowTitle;

  /// No description provided for @lab4FlowCaption1.
  ///
  /// In en, this message translates to:
  /// **'putExtra → route arguments'**
  String get lab4FlowCaption1;

  /// No description provided for @lab4FlowCaption2.
  ///
  /// In en, this message translates to:
  /// **'pop(result) → onActivityResult'**
  String get lab4FlowCaption2;

  /// No description provided for @lab4ExtraItem.
  ///
  /// In en, this message translates to:
  /// **'Intent extra #{index}'**
  String lab4ExtraItem(int index);

  /// No description provided for @lab4FlowStep1.
  ///
  /// In en, this message translates to:
  /// **'Screen 1'**
  String get lab4FlowStep1;

  /// No description provided for @lab4FlowStep2.
  ///
  /// In en, this message translates to:
  /// **'Screen 2'**
  String get lab4FlowStep2;

  /// No description provided for @lab4FlowStep3.
  ///
  /// In en, this message translates to:
  /// **'Screen 1'**
  String get lab4FlowStep3;

  /// No description provided for @lab4FlowNote.
  ///
  /// In en, this message translates to:
  /// **'putExtra → Navigator arguments · onActivityResult → Navigator.pop(result)'**
  String get lab4FlowNote;

  /// No description provided for @lab4EmptyInput.
  ///
  /// In en, this message translates to:
  /// **'Type something before sending.'**
  String get lab4EmptyInput;

  /// No description provided for @lab4Sent.
  ///
  /// In en, this message translates to:
  /// **'Sent to Screen 2.'**
  String get lab4Sent;

  /// No description provided for @lab4TeamNote.
  ///
  /// In en, this message translates to:
  /// **'Group members'**
  String get lab4TeamNote;

  /// No description provided for @lab5Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Internal Storage & SharedPreferences'**
  String get lab5Subtitle;

  /// No description provided for @lab5NoActionBar.
  ///
  /// In en, this message translates to:
  /// **'The Android ActionBar is hidden: this screen uses a custom Header.'**
  String get lab5NoActionBar;

  /// No description provided for @lab5FileTitle.
  ///
  /// In en, this message translates to:
  /// **'Internal file · test.txt'**
  String get lab5FileTitle;

  /// No description provided for @lab5FileHint.
  ///
  /// In en, this message translates to:
  /// **'Type the text you want to write into test.txt'**
  String get lab5FileHint;

  /// No description provided for @lab5Write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get lab5Write;

  /// No description provided for @lab5Read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get lab5Read;

  /// No description provided for @lab5FileLabel.
  ///
  /// In en, this message translates to:
  /// **'File content (scrollable)'**
  String get lab5FileLabel;

  /// No description provided for @lab5FileEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Press Read to load test.txt.'**
  String get lab5FileEmptyHint;

  /// No description provided for @lab5Written.
  ///
  /// In en, this message translates to:
  /// **'test.txt written successfully.'**
  String get lab5Written;

  /// No description provided for @lab5ReadDone.
  ///
  /// In en, this message translates to:
  /// **'test.txt read successfully.'**
  String get lab5ReadDone;

  /// No description provided for @lab5Missing.
  ///
  /// In en, this message translates to:
  /// **'test.txt does not exist yet. Write something first.'**
  String get lab5Missing;

  /// No description provided for @lab5EmptyFile.
  ///
  /// In en, this message translates to:
  /// **'test.txt exists but is empty.'**
  String get lab5EmptyFile;

  /// No description provided for @lab5EnterText.
  ///
  /// In en, this message translates to:
  /// **'Please enter some text first.'**
  String get lab5EnterText;

  /// No description provided for @lab5PrefsTitle.
  ///
  /// In en, this message translates to:
  /// **'SharedPreferences'**
  String get lab5PrefsTitle;

  /// No description provided for @lab5Passview.
  ///
  /// In en, this message translates to:
  /// **'Passview (password)'**
  String get lab5Passview;

  /// No description provided for @lab5PassviewHint.
  ///
  /// In en, this message translates to:
  /// **'Saved automatically and used to lock the protected area.'**
  String get lab5PassviewHint;

  /// No description provided for @lab5AutoSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved automatically.'**
  String get lab5AutoSaved;

  /// No description provided for @lab5ShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get lab5ShowPassword;

  /// No description provided for @lab5HidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get lab5HidePassword;

  /// No description provided for @lab5Name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get lab5Name;

  /// No description provided for @lab5Age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get lab5Age;

  /// No description provided for @lab5City.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get lab5City;

  /// No description provided for @lab5ProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved profile'**
  String get lab5ProfileTitle;

  /// No description provided for @lab5ProfileEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a name, an age and a city, then restart the app to see them here.'**
  String get lab5ProfileEmpty;

  /// No description provided for @lab5Profile.
  ///
  /// In en, this message translates to:
  /// **'Name: {name}, Age: {age}, City: {city}'**
  String lab5Profile(String name, String age, String city);

  /// No description provided for @lab5AgeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Age must be a whole number.'**
  String get lab5AgeInvalid;

  /// No description provided for @lab5SavedProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get lab5SavedProfile;

  /// No description provided for @lab5ProtectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Password-protected area'**
  String get lab5ProtectedTitle;

  /// No description provided for @lab5LockedBody.
  ///
  /// In en, this message translates to:
  /// **'This area is locked. Use the Passview password above.'**
  String get lab5LockedBody;

  /// No description provided for @lab5UnlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Confidential area'**
  String get lab5UnlockedTitle;

  /// No description provided for @lab5Confidential.
  ///
  /// In en, this message translates to:
  /// **'Confidential info'**
  String get lab5Confidential;

  /// No description provided for @lab5ConfidentialHint.
  ///
  /// In en, this message translates to:
  /// **'Stored in SharedPreferences while unlocked.'**
  String get lab5ConfidentialHint;

  /// No description provided for @lab5ConfidentialSaved.
  ///
  /// In en, this message translates to:
  /// **'Confidential info saved.'**
  String get lab5ConfidentialSaved;

  /// No description provided for @lab5ConfidentialEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing confidential saved yet.'**
  String get lab5ConfidentialEmpty;

  /// No description provided for @lab6Subtitle.
  ///
  /// In en, this message translates to:
  /// **'SQLite ↔ sqflite'**
  String get lab6Subtitle;

  /// No description provided for @lab6LockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get lab6LockedTitle;

  /// No description provided for @lab6LockedBody.
  ///
  /// In en, this message translates to:
  /// **'The data-entry form is protected by a password stored in SharedPreferences.'**
  String get lab6LockedBody;

  /// No description provided for @lab6Name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get lab6Name;

  /// No description provided for @lab6Surname.
  ///
  /// In en, this message translates to:
  /// **'Surname'**
  String get lab6Surname;

  /// No description provided for @lab6Write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get lab6Write;

  /// No description provided for @lab6Read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get lab6Read;

  /// No description provided for @lab6Clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get lab6Clear;

  /// No description provided for @lab6FormTitle.
  ///
  /// In en, this message translates to:
  /// **'peopleList · insert'**
  String get lab6FormTitle;

  /// No description provided for @lab6ListTitle.
  ///
  /// In en, this message translates to:
  /// **'peopleList · records'**
  String get lab6ListTitle;

  /// No description provided for @lab6Schema.
  ///
  /// In en, this message translates to:
  /// **'_id INTEGER PRIMARY KEY AUTOINCREMENT · name TEXT · surname TEXT · version 1'**
  String get lab6Schema;

  /// No description provided for @lab6Required.
  ///
  /// In en, this message translates to:
  /// **'Both Name and Surname are required.'**
  String get lab6Required;

  /// No description provided for @lab6Inserted.
  ///
  /// In en, this message translates to:
  /// **'Record inserted.'**
  String get lab6Inserted;

  /// No description provided for @lab6Empty.
  ///
  /// In en, this message translates to:
  /// **'Database is empty'**
  String get lab6Empty;

  /// No description provided for @lab6Cleared.
  ///
  /// In en, this message translates to:
  /// **'All records deleted.'**
  String get lab6Cleared;

  /// No description provided for @lab6ConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear the whole table?'**
  String get lab6ConfirmTitle;

  /// No description provided for @lab6ConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Every row in peopleList will be deleted. This cannot be undone.'**
  String get lab6ConfirmBody;

  /// No description provided for @lab6RecordCount.
  ///
  /// In en, this message translates to:
  /// **'{count} record(s)'**
  String lab6RecordCount(int count);

  /// No description provided for @lab6SwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe a row to the end to delete only that record.'**
  String get lab6SwipeHint;

  /// No description provided for @lab6DeleteRecord.
  ///
  /// In en, this message translates to:
  /// **'Delete record'**
  String get lab6DeleteRecord;

  /// No description provided for @lab6EditRecord.
  ///
  /// In en, this message translates to:
  /// **'Edit record'**
  String get lab6EditRecord;

  /// No description provided for @lab6EditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit record'**
  String get lab6EditTitle;

  /// No description provided for @lab6Update.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get lab6Update;

  /// No description provided for @lab6Updated.
  ///
  /// In en, this message translates to:
  /// **'Record updated.'**
  String get lab6Updated;

  /// No description provided for @lab6ExtraTitle.
  ///
  /// In en, this message translates to:
  /// **'Extra · one SharedPreferences value'**
  String get lab6ExtraTitle;

  /// No description provided for @lab6ExtraKey.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get lab6ExtraKey;

  /// No description provided for @lab6ExtraValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get lab6ExtraValue;

  /// No description provided for @lab6ExtraSave.
  ///
  /// In en, this message translates to:
  /// **'Save value'**
  String get lab6ExtraSave;

  /// No description provided for @lab6ExtraSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved {key} = {value}. It survives an app restart.'**
  String lab6ExtraSaved(String key, String value);

  /// No description provided for @lab6ExtraEmpty.
  ///
  /// In en, this message translates to:
  /// **'No extra value saved yet.'**
  String get lab6ExtraEmpty;

  /// No description provided for @lab6ExtraRequired.
  ///
  /// In en, this message translates to:
  /// **'Key and value are both required.'**
  String get lab6ExtraRequired;

  /// No description provided for @lab6PasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Stored in SharedPreferences · default: admin'**
  String get lab6PasswordHint;

  /// No description provided for @studyTitle.
  ///
  /// In en, this message translates to:
  /// **'Self-Test'**
  String get studyTitle;

  /// No description provided for @studySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review questions from the lab sheet, each with its Flutter counterpart.'**
  String get studySubtitle;

  /// No description provided for @studyModeCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get studyModeCards;

  /// No description provided for @studyModeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get studyModeQuiz;

  /// No description provided for @studyShowAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show answer'**
  String get studyShowAnswer;

  /// No description provided for @studyHideAnswer.
  ///
  /// In en, this message translates to:
  /// **'Hide answer'**
  String get studyHideAnswer;

  /// No description provided for @studyAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get studyAnswer;

  /// No description provided for @studyReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get studyReveal;

  /// No description provided for @studyNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get studyNext;

  /// No description provided for @studyPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get studyPrev;

  /// No description provided for @studyKnown.
  ///
  /// In en, this message translates to:
  /// **'I know it'**
  String get studyKnown;

  /// No description provided for @studyStillLearning.
  ///
  /// In en, this message translates to:
  /// **'Still learning'**
  String get studyStillLearning;

  /// No description provided for @studyProgress.
  ///
  /// In en, this message translates to:
  /// **'{current} of {total}'**
  String studyProgress(int current, int total);

  /// No description provided for @studyKnownCount.
  ///
  /// In en, this message translates to:
  /// **'Known: {known} of {total}'**
  String studyKnownCount(int known, int total);

  /// No description provided for @lab3Q1.
  ///
  /// In en, this message translates to:
  /// **'What is a Fragment?'**
  String get lab3Q1;

  /// No description provided for @lab3A1.
  ///
  /// In en, this message translates to:
  /// **'A Fragment is a reusable, self-contained piece of the UI with its own layout and lifecycle, hosted by an Activity. ▸ Flutter: a Widget.'**
  String get lab3A1;

  /// No description provided for @lab3Q2.
  ///
  /// In en, this message translates to:
  /// **'How is a Fragment created?'**
  String get lab3Q2;

  /// No description provided for @lab3A2.
  ///
  /// In en, this message translates to:
  /// **'By extending Fragment (or FragmentContainerView XML + a Fragment class) and instantiating it, usually with arguments passed through a Bundle. ▸ Flutter: instantiate a widget class directly, or pass parameters to a route.'**
  String get lab3A2;

  /// No description provided for @lab3Q3.
  ///
  /// In en, this message translates to:
  /// **'How is a Fragment displayed?'**
  String get lab3Q3;

  /// No description provided for @lab3A3.
  ///
  /// In en, this message translates to:
  /// **'With supportFragmentManager.commit \'{\' replace(containerId, fragment) \'}\', where containerId is the id of the FragmentContainerView. ▸ Flutter: return the widget from build() or swap it inside AnimatedSwitcher.'**
  String get lab3A3;

  /// No description provided for @lab3Q4.
  ///
  /// In en, this message translates to:
  /// **'What is FragmentContainerView?'**
  String get lab3Q4;

  /// No description provided for @lab3A4.
  ///
  /// In en, this message translates to:
  /// **'The container view in the Activity layout that holds exactly one fragment at a time; it is the target of every replace() transaction. ▸ Flutter: the child slot of AnimatedSwitcher.'**
  String get lab3A4;

  /// No description provided for @lab3Q5.
  ///
  /// In en, this message translates to:
  /// **'What is supportFragmentManager for?'**
  String get lab3Q5;

  /// No description provided for @lab3A5.
  ///
  /// In en, this message translates to:
  /// **'It manages fragment transactions and the back stack (commit, replace, addToBackStack) so fragments can be added, removed and undone. ▸ Flutter: Navigator / go_router / a state provider.'**
  String get lab3A5;

  /// No description provided for @lab4Q1.
  ///
  /// In en, this message translates to:
  /// **'What is an Activity?'**
  String get lab4Q1;

  /// No description provided for @lab4A1.
  ///
  /// In en, this message translates to:
  /// **'A single screen with its own lifecycle, owned by the Android system and reached through the manifest. ▸ Flutter: a route/page managed by Navigator or go_router.'**
  String get lab4A1;

  /// No description provided for @lab4Q2.
  ///
  /// In en, this message translates to:
  /// **'How is an Activity created?'**
  String get lab4Q2;

  /// No description provided for @lab4A2.
  ///
  /// In en, this message translates to:
  /// **'Declare it in AndroidManifest.xml, extend AppCompatActivity and setContentView(R.layout.x). ▸ Flutter: add a GoRoute and build its page widget.'**
  String get lab4A2;

  /// No description provided for @lab4Q3.
  ///
  /// In en, this message translates to:
  /// **'How do you move between Activities?'**
  String get lab4Q3;

  /// No description provided for @lab4A3.
  ///
  /// In en, this message translates to:
  /// **'With an explicit Intent: startActivity(intent) — and startActivityForResult(...) when you need an answer back. ▸ Flutter: context.push() and pop(result).'**
  String get lab4A3;

  /// No description provided for @lab4Q4.
  ///
  /// In en, this message translates to:
  /// **'How is data passed?'**
  String get lab4Q4;

  /// No description provided for @lab4A4.
  ///
  /// In en, this message translates to:
  /// **'intent.putExtra(key, value) on the sender and getStringExtra(key) on the receiver; the reply comes back through the result Intent. ▸ Flutter: route arguments (extra:) and Navigator.pop(result).'**
  String get lab4A4;

  /// No description provided for @lab5Q1.
  ///
  /// In en, this message translates to:
  /// **'What is ConstraintLayout?'**
  String get lab5Q1;

  /// No description provided for @lab5A1.
  ///
  /// In en, this message translates to:
  /// **'A layout that positions children by constraints to parents or other views instead of fixed nesting, with chains, guidelines and bias. ▸ Flutter: Row/Column/Stack plus Expanded, Spacer and alignment.'**
  String get lab5A1;

  /// No description provided for @lab5Q2.
  ///
  /// In en, this message translates to:
  /// **'What is a View and what are examples?'**
  String get lab5Q2;

  /// No description provided for @lab5A2.
  ///
  /// In en, this message translates to:
  /// **'View is the base class of every visual element on screen. Examples: TextView, EditText, Button, ImageView. ▸ Flutter: Widget — Text, TextField, ElevatedButton, Image.'**
  String get lab5A2;

  /// No description provided for @lab5Q3.
  ///
  /// In en, this message translates to:
  /// **'Which tools are used to work with files?'**
  String get lab5Q3;

  /// No description provided for @lab5A3.
  ///
  /// In en, this message translates to:
  /// **'File / FileOutputStream / InputStream, context.openFileInput and openFileOutput, plus Kotlin\'\'s use \'{\' \'}\' to close streams safely. ▸ Flutter: dart:io File plus path_provider for the app-private directory.'**
  String get lab5A3;

  /// No description provided for @lab5Q4.
  ///
  /// In en, this message translates to:
  /// **'What does use \'{\' \'}\' do in Kotlin?'**
  String get lab5Q4;

  /// No description provided for @lab5A4.
  ///
  /// In en, this message translates to:
  /// **'It opens a Closeable, runs the block and always closes the resource, even if an exception is thrown. ▸ Flutter: no equivalent needed — dart:io closes the file automatically.'**
  String get lab5A4;

  /// No description provided for @lab5Q5.
  ///
  /// In en, this message translates to:
  /// **'What are resources for?'**
  String get lab5Q5;

  /// No description provided for @lab5A5.
  ///
  /// In en, this message translates to:
  /// **'They keep strings, colours, dimensions and drawables out of the code so they can be translated and themed — res/values/strings.xml and its -ar variant. ▸ Flutter: .arb files with flutter gen-l10n.'**
  String get lab5A5;

  /// No description provided for @lab5Q6.
  ///
  /// In en, this message translates to:
  /// **'What is SharedPreferences and how does it work?'**
  String get lab5Q6;

  /// No description provided for @lab5A6.
  ///
  /// In en, this message translates to:
  /// **'An XML-backed key-value store in the app\'\'s private storage: you read once with getAll()/getXxx() and write with edit().putXxx().apply(). ▸ Flutter: the shared_preferences package.'**
  String get lab5A6;

  /// No description provided for @lab5Q7.
  ///
  /// In en, this message translates to:
  /// **'What is View Binding for?'**
  String get lab5Q7;

  /// No description provided for @lab5A7.
  ///
  /// In en, this message translates to:
  /// **'It replaces findViewById with generated, type-safe view references, avoiding null pointers and stale ids. ▸ Flutter: no equivalent needed — you keep widget references or use state providers.'**
  String get lab5A7;

  /// No description provided for @lab6Q1.
  ///
  /// In en, this message translates to:
  /// **'Why SQLiteOpenHelper?'**
  String get lab6Q1;

  /// No description provided for @lab6A1.
  ///
  /// In en, this message translates to:
  /// **'It manages opening the database, creating it on first use and upgrading it when the schema changes, plus transactions. ▸ Flutter: the sqflite package.'**
  String get lab6A1;

  /// No description provided for @lab6Q2.
  ///
  /// In en, this message translates to:
  /// **'What information is needed to create a table?'**
  String get lab6Q2;

  /// No description provided for @lab6A2.
  ///
  /// In en, this message translates to:
  /// **'The table name, the columns with their types and constraints — for example _id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, surname TEXT. ▸ Flutter: the same CREATE TABLE executed through rawInsert().'**
  String get lab6A2;

  /// No description provided for @lab6Q3.
  ///
  /// In en, this message translates to:
  /// **'Why the database version number?'**
  String get lab6Q3;

  /// No description provided for @lab6A3.
  ///
  /// In en, this message translates to:
  /// **'It is compared with the stored version at open time; a mismatch triggers onUpgrade so existing user data can be migrated instead of lost. ▸ Flutter: openDatabase(path, version: 1, onCreate: ..., onUpgrade: ...).'**
  String get lab6A3;

  /// No description provided for @lab6Q4.
  ///
  /// In en, this message translates to:
  /// **'Which methods are mandatory when extending SQLiteOpenHelper?'**
  String get lab6Q4;

  /// No description provided for @lab6A4.
  ///
  /// In en, this message translates to:
  /// **'onCreate(db) runs on the first creation and onUpgrade(db, oldVersion, newVersion) runs on a version bump; both are abstract. onDowngrade is optional. ▸ Flutter: the onCreate / onUpgrade callbacks of openDatabase().'**
  String get lab6A4;

  /// No description provided for @lab6Q5.
  ///
  /// In en, this message translates to:
  /// **'Explain the logic of read and write.'**
  String get lab6Q5;

  /// No description provided for @lab6A5.
  ///
  /// In en, this message translates to:
  /// **'Write = validate the input, then insert with ContentValues and a row id returned; read = query() all rows, map each Cursor row to an object and refresh the list; clear = delete the table. ▸ Flutter: insert returns the new row id, query returns a List<Map>, deleteAll uses delete(table).'**
  String get lab6A5;

  /// No description provided for @lab6Q6.
  ///
  /// In en, this message translates to:
  /// **'What are constants used for?'**
  String get lab6Q6;

  /// No description provided for @lab6A6.
  ///
  /// In en, this message translates to:
  /// **'static final/const names for the database, the table and every column avoid typos, keep the schema in one place and make refactoring safe. ▸ Flutter: static const members of the DbHelper class.'**
  String get lab6A6;

  /// No description provided for @lab2Q1.
  ///
  /// In en, this message translates to:
  /// **'What is an Activity?'**
  String get lab2Q1;

  /// No description provided for @lab2A1.
  ///
  /// In en, this message translates to:
  /// **'A single screen of the application with its own lifecycle and layout, declared in AndroidManifest.xml. ▸ Flutter: a route/page managed by Navigator or go_router.'**
  String get lab2A1;

  /// No description provided for @lab2Q2.
  ///
  /// In en, this message translates to:
  /// **'What is XML?'**
  String get lab2Q2;

  /// No description provided for @lab2A2.
  ///
  /// In en, this message translates to:
  /// **'A markup language that describes structured data as nested tags. ▸ Flutter: Dart code builds the same tree of objects.'**
  String get lab2A2;

  /// No description provided for @lab2Q3.
  ///
  /// In en, this message translates to:
  /// **'What is XML used for in Android applications?'**
  String get lab2Q3;

  /// No description provided for @lab2A3.
  ///
  /// In en, this message translates to:
  /// **'Layouts (activity_main.xml), strings, colors, dimensions and the manifest — resources kept outside the code. ▸ Flutter: .arb files for text and Dart for layouts.'**
  String get lab2A3;

  /// No description provided for @lab2Q4.
  ///
  /// In en, this message translates to:
  /// **'What is the TextView element responsible for?'**
  String get lab2Q4;

  /// No description provided for @lab2A4.
  ///
  /// In en, this message translates to:
  /// **'It displays read-only text on the screen. ▸ Flutter: the Text widget.'**
  String get lab2A4;

  /// No description provided for @lab2Q5.
  ///
  /// In en, this message translates to:
  /// **'Where does the Second class point to the xml responsible for its Layout?'**
  String get lab2Q5;

  /// No description provided for @lab2A5.
  ///
  /// In en, this message translates to:
  /// **'Inside onCreate through setContentView(R.layout.second_activity). ▸ Flutter: the widget returned by the route\'\'s pageBuilder.'**
  String get lab2A5;

  /// No description provided for @lab2Q6.
  ///
  /// In en, this message translates to:
  /// **'Where are the username and password stored in the application?'**
  String get lab2Q6;

  /// No description provided for @lab2A6.
  ///
  /// In en, this message translates to:
  /// **'In the EditText fields (R.id.edit_user / R.id.edit_password); their text is read when the Login button is pressed. ▸ Flutter: TextEditingController.text.'**
  String get lab2A6;

  /// No description provided for @lab2Q7.
  ///
  /// In en, this message translates to:
  /// **'What are val and var variables in Kotlin?'**
  String get lab2Q7;

  /// No description provided for @lab2A7.
  ///
  /// In en, this message translates to:
  /// **'val declares an immutable read-only binding, var a mutable one. ▸ Flutter/Dart: final (immutable) versus var (mutable).'**
  String get lab2A7;

  /// No description provided for @lab2Q8.
  ///
  /// In en, this message translates to:
  /// **'What is lateinit?'**
  String get lab2Q8;

  /// No description provided for @lab2A8.
  ///
  /// In en, this message translates to:
  /// **'A promise that a non-null property will be initialized later, before its first use; accessing it earlier throws. ▸ Flutter/Dart: late final with a lazy initializer.'**
  String get lab2A8;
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
