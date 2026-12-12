// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Android Labs Hub';

  @override
  String get appTagline => 'Five Android labs, one modern Flutter app';

  @override
  String get homeTitle => 'Labs';

  @override
  String get homeSubtitle =>
      'Open a lab. Every card maps an Android concept to its Flutter counterpart.';

  @override
  String get lab3Title => 'Lab 3 · Fragments';

  @override
  String get lab3CardDesc => 'Three fragments that switch inside one screen.';

  @override
  String get lab4Title => 'Lab 4 · Intent Extras';

  @override
  String get lab4CardDesc => 'Two screens that pass data back and forth.';

  @override
  String get lab5Title => 'Lab 5 · Files & SharedPreferences';

  @override
  String get lab5CardDesc =>
      'Read and write a file, then persist key-value data.';

  @override
  String get lab6Title => 'Lab 6 · SQLite';

  @override
  String get lab6CardDesc => 'A password-protected database list with CRUD.';

  @override
  String get lab2Title => 'Lab 2 · Login';

  @override
  String get lab2CardDesc =>
      'Three attempts to sign in — then the entrance locks.';

  @override
  String get loading => 'Loading…';

  @override
  String get emptyState => 'Nothing here yet';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get done => 'Done';

  @override
  String get locked => 'Locked';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String errorGeneric(String error) {
    return 'Something went wrong: $error';
  }

  @override
  String get study => 'Self-Test';

  @override
  String get conceptMapping => 'Concept Mapping';

  @override
  String get showConcepts => 'Show the Android → Flutter mapping';

  @override
  String get hideConcepts => 'Hide the mapping';

  @override
  String get password => 'Password';

  @override
  String get enterPassword => 'Enter the password to continue';

  @override
  String get wrongPassword => 'Wrong password. Please try again.';

  @override
  String get unlock => 'Unlock';

  @override
  String get lock => 'Lock';

  @override
  String get lockAgain => 'Lock again';

  @override
  String get changePassword => 'Change Password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm the new password';

  @override
  String get passwordsDoNotMatch => 'The two new passwords do not match.';

  @override
  String get passwordChanged => 'Password changed successfully.';

  @override
  String get passwordDefaultHint => 'Default password: admin';

  @override
  String get passwordEmpty => 'The new password cannot be empty.';

  @override
  String get studentsLabel => 'Group students';

  @override
  String get groupNumberLabel => 'Group number';

  @override
  String get githubRepo => 'Open GitHub Repo';

  @override
  String get githubInvalid => 'The GitHub URL in Settings is not valid.';

  @override
  String get screenshotProtection => 'Screenshot protection (FLAG_SECURE)';

  @override
  String get secureOn => 'Screenshots are blocked by FLAG_SECURE.';

  @override
  String get secureOff => 'Screenshot protection is off.';

  @override
  String get secureUnavailable =>
      'Screenshot protection is only available on Android.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle =>
      'These values replace strings.xml defaults and persist across restarts.';

  @override
  String get settingsStudents => 'Students (comma separated)';

  @override
  String get settingsStudentsHint => 'e.g. Ali, Sara, Omar';

  @override
  String get settingsGroup => 'Group number';

  @override
  String get settingsGithub => 'GitHub repository URL';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'Device default';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsLanguageRu => 'Russian';

  @override
  String get settingsSaved => 'Settings saved.';

  @override
  String get settingsInvalidUrl => 'Enter a valid https:// URL.';

  @override
  String get settingsReset => 'Reset to defaults';

  @override
  String get lab2Subtitle => 'Activity ↔ route';

  @override
  String get lab2Authorization => 'Authorization';

  @override
  String get lab2User => 'User';

  @override
  String get lab2UserHint => 'enter name';

  @override
  String get lab2PasswordHint => 'enter password';

  @override
  String get lab2Login => 'Login';

  @override
  String lab2AttemptsCount(int count) {
    return 'Attempts left: $count';
  }

  @override
  String get lab2WrongData => 'Wrong data!';

  @override
  String get lab2Blocked => 'The entrance is blocked!!!';

  @override
  String get lab2LoggedIn => 'Login completed!';

  @override
  String get lab2Success => 'You have successfully logged in!';

  @override
  String get lab2SecondNote =>
      'Android: this is the Second activity, opened by startActivity(intent) after a correct login.';

  @override
  String get lab2SecondDetail =>
      'Android: MainActivity checks the login and password, then runs startActivity(Intent(this, Second::class.java)). Here the same jump is context.push(Routes.lab2Success), and the back button is finish().';

  @override
  String get lab2Logout => 'Log out';

  @override
  String get lab2CredentialsHint => 'Demo credentials: admin / admin';

  @override
  String get lab3Subtitle => 'Fragment ↔ Widget';

  @override
  String get lab3First => 'First';

  @override
  String get lab3Second => 'Second';

  @override
  String get lab3Third => 'Third';

  @override
  String get lab3Toggle => 'Toggle';

  @override
  String get lab3Fragment1 => 'Fragment 1';

  @override
  String get lab3Fragment2 => 'Fragment 2';

  @override
  String get lab3Fragment3 => 'Fragment 3';

  @override
  String get lab3Fragment1Body =>
      'The first fragment. In Android this view lives inside a FragmentContainerView.';

  @override
  String get lab3Fragment2Body =>
      'The second fragment. Only one fragment is attached to the container at a time.';

  @override
  String get lab3Fragment3Body =>
      'The third fragment. It shows the city of the campus — Saint Petersburg.';

  @override
  String get lab3CityLabel => 'City';

  @override
  String get lab3CityName => 'Saint Petersburg';

  @override
  String get lab3CityNote => 'Okhta Mall, 4 floors · 259 access points';

  @override
  String get lab3AndroidNote =>
      'Android: three buttons call supportFragmentManager.commit { replace(R.id.container, fragment) }.';

  @override
  String get lab3ToggleNote =>
      'The Toggle button cycles through all three fragments with a single tap.';

  @override
  String get conceptFragment => 'Fragment → Widget';

  @override
  String get conceptFragmentDesc =>
      'A Fragment is a reusable, self-contained part of the UI. In Flutter the same role belongs to a Widget that can be moved around the tree.';

  @override
  String get conceptContainer => 'FragmentContainerView → AnimatedSwitcher';

  @override
  String get conceptContainerDesc =>
      'FragmentContainerView is the host container that holds exactly one fragment. AnimatedSwitcher swaps the child widget and animates the transition.';

  @override
  String get conceptCommit =>
      'supportFragmentManager.commit { replace() } → setState';

  @override
  String get conceptCommitDesc =>
      'commit() applies the fragment transaction. In Flutter you call setState (or a Riverpod provider) and the framework rebuilds the subtree.';

  @override
  String get conceptFragmentState => 'FragmentManager → state management';

  @override
  String get conceptFragmentStateDesc =>
      'FragmentManager keeps the back stack of fragments. In Flutter Navigator, go_router or a Riverpod provider play that role.';

  @override
  String get lab4Subtitle => 'Intent ↔ Navigator arguments';

  @override
  String get lab4Screen1 => 'Screen 1';

  @override
  String get lab4Screen2 => 'Screen 2';

  @override
  String get lab4Screen3 => 'Screen 3';

  @override
  String get lab4Field1 => 'First text (data from the Intent)';

  @override
  String get lab4Field2 =>
      'Second text (extra field required by the assignment)';

  @override
  String get lab4FieldCity => 'City (sent to Screen 3)';

  @override
  String get lab4CityTitle => 'City received';

  @override
  String get lab4CityName => 'Saint Petersburg';

  @override
  String get lab4EmptyCity => 'Type a city name before sending to Screen 3.';

  @override
  String get lab4TargetLabel => 'Send the extras to:';

  @override
  String get lab4SendTo3 => 'Send to Screen 3';

  @override
  String get lab4Send => 'Send';

  @override
  String get lab4SendBack => 'Send back';

  @override
  String get lab4Exit => 'Exit';

  @override
  String get lab4ArgsLabel => 'Intent Extras (route arguments)';

  @override
  String get lab4Received => 'Received from Screen 1';

  @override
  String get lab4Returned => 'textFromAct2 · returned by Screen 2';

  @override
  String get lab4ReturnedEmpty =>
      'Nothing returned yet — use the field below in Screen 2.';

  @override
  String get lab4FlowTitle => 'Data flow';

  @override
  String get lab4FlowCaption1 => 'putExtra → route arguments';

  @override
  String get lab4FlowCaption2 => 'pop(result) → onActivityResult';

  @override
  String lab4ExtraItem(int index) {
    return 'Intent extra #$index';
  }

  @override
  String get lab4FlowStep1 => 'Screen 1';

  @override
  String get lab4FlowStep2 => 'Screen 2';

  @override
  String get lab4FlowStep3 => 'Screen 1';

  @override
  String get lab4FlowNote =>
      'putExtra → Navigator arguments · onActivityResult → Navigator.pop(result)';

  @override
  String get lab4EmptyInput => 'Type something before sending.';

  @override
  String get lab4Sent => 'Sent to Screen 2.';

  @override
  String get lab4TeamNote => 'Group members';

  @override
  String get lab5Subtitle => 'Internal Storage & SharedPreferences';

  @override
  String get lab5NoActionBar =>
      'The Android ActionBar is hidden: this screen uses a custom Header.';

  @override
  String get lab5FileTitle => 'Internal file · test.txt';

  @override
  String get lab5FileHint => 'Type the text you want to write into test.txt';

  @override
  String get lab5Write => 'Write';

  @override
  String get lab5Read => 'Read';

  @override
  String get lab5FileLabel => 'File content (scrollable)';

  @override
  String get lab5FileEmptyHint => 'Press Read to load test.txt.';

  @override
  String get lab5Written => 'test.txt written successfully.';

  @override
  String get lab5ReadDone => 'test.txt read successfully.';

  @override
  String get lab5Missing =>
      'test.txt does not exist yet. Write something first.';

  @override
  String get lab5EmptyFile => 'test.txt exists but is empty.';

  @override
  String get lab5EnterText => 'Please enter some text first.';

  @override
  String get lab5PrefsTitle => 'SharedPreferences';

  @override
  String get lab5Passview => 'Passview (password)';

  @override
  String get lab5PassviewHint =>
      'Saved automatically and used to lock the protected area.';

  @override
  String get lab5AutoSaved => 'Saved automatically.';

  @override
  String get lab5ShowPassword => 'Show password';

  @override
  String get lab5HidePassword => 'Hide password';

  @override
  String get lab5Name => 'Name';

  @override
  String get lab5Age => 'Age';

  @override
  String get lab5City => 'City';

  @override
  String get lab5ProfileTitle => 'Saved profile';

  @override
  String get lab5ProfileEmpty =>
      'Enter a name, an age and a city, then restart the app to see them here.';

  @override
  String lab5Profile(String name, String age, String city) {
    return 'Name: $name, Age: $age, City: $city';
  }

  @override
  String get lab5AgeInvalid => 'Age must be a whole number.';

  @override
  String get lab5SavedProfile => 'Profile saved.';

  @override
  String get lab5ProtectedTitle => 'Password-protected area';

  @override
  String get lab5LockedBody =>
      'This area is locked. Use the Passview password above.';

  @override
  String get lab5UnlockedTitle => 'Confidential area';

  @override
  String get lab5Confidential => 'Confidential info';

  @override
  String get lab5ConfidentialHint =>
      'Stored in SharedPreferences while unlocked.';

  @override
  String get lab5ConfidentialSaved => 'Confidential info saved.';

  @override
  String get lab5ConfidentialEmpty => 'Nothing confidential saved yet.';

  @override
  String get lab6Subtitle => 'SQLite ↔ sqflite';

  @override
  String get lab6LockedTitle => 'Locked';

  @override
  String get lab6LockedBody =>
      'The data-entry form is protected by a password stored in SharedPreferences.';

  @override
  String get lab6Name => 'Name';

  @override
  String get lab6Surname => 'Surname';

  @override
  String get lab6Write => 'Write';

  @override
  String get lab6Read => 'Read';

  @override
  String get lab6Clear => 'Clear';

  @override
  String get lab6FormTitle => 'peopleList · insert';

  @override
  String get lab6ListTitle => 'peopleList · records';

  @override
  String get lab6Schema =>
      '_id INTEGER PRIMARY KEY AUTOINCREMENT · name TEXT · surname TEXT · version 1';

  @override
  String get lab6Required => 'Both Name and Surname are required.';

  @override
  String get lab6Inserted => 'Record inserted.';

  @override
  String get lab6Empty => 'Database is empty';

  @override
  String get lab6Cleared => 'All records deleted.';

  @override
  String get lab6ConfirmTitle => 'Clear the whole table?';

  @override
  String get lab6ConfirmBody =>
      'Every row in peopleList will be deleted. This cannot be undone.';

  @override
  String lab6RecordCount(int count) {
    return '$count record(s)';
  }

  @override
  String get lab6SwipeHint =>
      'Swipe a row to the end to delete only that record.';

  @override
  String get lab6DeleteRecord => 'Delete record';

  @override
  String get lab6EditRecord => 'Edit record';

  @override
  String get lab6EditTitle => 'Edit record';

  @override
  String get lab6Update => 'Save changes';

  @override
  String get lab6Updated => 'Record updated.';

  @override
  String get lab6ExtraTitle => 'Extra · one SharedPreferences value';

  @override
  String get lab6ExtraKey => 'Key';

  @override
  String get lab6ExtraValue => 'Value';

  @override
  String get lab6ExtraSave => 'Save value';

  @override
  String lab6ExtraSaved(String key, String value) {
    return 'Saved $key = $value. It survives an app restart.';
  }

  @override
  String get lab6ExtraEmpty => 'No extra value saved yet.';

  @override
  String get lab6ExtraRequired => 'Key and value are both required.';

  @override
  String get lab6PasswordHint => 'Stored in SharedPreferences · default: admin';

  @override
  String get studyTitle => 'Self-Test';

  @override
  String get studySubtitle =>
      'Review questions from the lab sheet, each with its Flutter counterpart.';

  @override
  String get studyModeCards => 'Cards';

  @override
  String get studyModeQuiz => 'Quiz';

  @override
  String get studyShowAnswer => 'Show answer';

  @override
  String get studyHideAnswer => 'Hide answer';

  @override
  String get studyAnswer => 'Answer';

  @override
  String get studyReveal => 'Reveal';

  @override
  String get studyNext => 'Next';

  @override
  String get studyPrev => 'Previous';

  @override
  String get studyKnown => 'I know it';

  @override
  String get studyStillLearning => 'Still learning';

  @override
  String studyProgress(int current, int total) {
    return '$current of $total';
  }

  @override
  String studyKnownCount(int known, int total) {
    return 'Known: $known of $total';
  }

  @override
  String get lab3Q1 => 'What is a Fragment?';

  @override
  String get lab3A1 =>
      'A Fragment is a reusable, self-contained piece of the UI with its own layout and lifecycle, hosted by an Activity. ▸ Flutter: a Widget.';

  @override
  String get lab3Q2 => 'How is a Fragment created?';

  @override
  String get lab3A2 =>
      'By extending Fragment (or FragmentContainerView XML + a Fragment class) and instantiating it, usually with arguments passed through a Bundle. ▸ Flutter: instantiate a widget class directly, or pass parameters to a route.';

  @override
  String get lab3Q3 => 'How is a Fragment displayed?';

  @override
  String get lab3A3 =>
      'With supportFragmentManager.commit { replace(containerId, fragment) }, where containerId is the id of the FragmentContainerView. ▸ Flutter: return the widget from build() or swap it inside AnimatedSwitcher.';

  @override
  String get lab3Q4 => 'What is FragmentContainerView?';

  @override
  String get lab3A4 =>
      'The container view in the Activity layout that holds exactly one fragment at a time; it is the target of every replace() transaction. ▸ Flutter: the child slot of AnimatedSwitcher.';

  @override
  String get lab3Q5 => 'What is supportFragmentManager for?';

  @override
  String get lab3A5 =>
      'It manages fragment transactions and the back stack (commit, replace, addToBackStack) so fragments can be added, removed and undone. ▸ Flutter: Navigator / go_router / a state provider.';

  @override
  String get lab4Q1 => 'What is an Activity?';

  @override
  String get lab4A1 =>
      'A single screen with its own lifecycle, owned by the Android system and reached through the manifest. ▸ Flutter: a route/page managed by Navigator or go_router.';

  @override
  String get lab4Q2 => 'How is an Activity created?';

  @override
  String get lab4A2 =>
      'Declare it in AndroidManifest.xml, extend AppCompatActivity and setContentView(R.layout.x). ▸ Flutter: add a GoRoute and build its page widget.';

  @override
  String get lab4Q3 => 'How do you move between Activities?';

  @override
  String get lab4A3 =>
      'With an explicit Intent: startActivity(intent) — and startActivityForResult(...) when you need an answer back. ▸ Flutter: context.push() and pop(result).';

  @override
  String get lab4Q4 => 'How is data passed?';

  @override
  String get lab4A4 =>
      'intent.putExtra(key, value) on the sender and getStringExtra(key) on the receiver; the reply comes back through the result Intent. ▸ Flutter: route arguments (extra:) and Navigator.pop(result).';

  @override
  String get lab5Q1 => 'What is ConstraintLayout?';

  @override
  String get lab5A1 =>
      'A layout that positions children by constraints to parents or other views instead of fixed nesting, with chains, guidelines and bias. ▸ Flutter: Row/Column/Stack plus Expanded, Spacer and alignment.';

  @override
  String get lab5Q2 => 'What is a View and what are examples?';

  @override
  String get lab5A2 =>
      'View is the base class of every visual element on screen. Examples: TextView, EditText, Button, ImageView. ▸ Flutter: Widget — Text, TextField, ElevatedButton, Image.';

  @override
  String get lab5Q3 => 'Which tools are used to work with files?';

  @override
  String get lab5A3 =>
      'File / FileOutputStream / InputStream, context.openFileInput and openFileOutput, plus Kotlin\'s use { } to close streams safely. ▸ Flutter: dart:io File plus path_provider for the app-private directory.';

  @override
  String get lab5Q4 => 'What does use { } do in Kotlin?';

  @override
  String get lab5A4 =>
      'It opens a Closeable, runs the block and always closes the resource, even if an exception is thrown. ▸ Flutter: no equivalent needed — dart:io closes the file automatically.';

  @override
  String get lab5Q5 => 'What are resources for?';

  @override
  String get lab5A5 =>
      'They keep strings, colours, dimensions and drawables out of the code so they can be translated and themed — res/values/strings.xml and its -ar variant. ▸ Flutter: .arb files with flutter gen-l10n.';

  @override
  String get lab5Q6 => 'What is SharedPreferences and how does it work?';

  @override
  String get lab5A6 =>
      'An XML-backed key-value store in the app\'s private storage: you read once with getAll()/getXxx() and write with edit().putXxx().apply(). ▸ Flutter: the shared_preferences package.';

  @override
  String get lab5Q7 => 'What is View Binding for?';

  @override
  String get lab5A7 =>
      'It replaces findViewById with generated, type-safe view references, avoiding null pointers and stale ids. ▸ Flutter: no equivalent needed — you keep widget references or use state providers.';

  @override
  String get lab6Q1 => 'Why SQLiteOpenHelper?';

  @override
  String get lab6A1 =>
      'It manages opening the database, creating it on first use and upgrading it when the schema changes, plus transactions. ▸ Flutter: the sqflite package.';

  @override
  String get lab6Q2 => 'What information is needed to create a table?';

  @override
  String get lab6A2 =>
      'The table name, the columns with their types and constraints — for example _id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, surname TEXT. ▸ Flutter: the same CREATE TABLE executed through rawInsert().';

  @override
  String get lab6Q3 => 'Why the database version number?';

  @override
  String get lab6A3 =>
      'It is compared with the stored version at open time; a mismatch triggers onUpgrade so existing user data can be migrated instead of lost. ▸ Flutter: openDatabase(path, version: 1, onCreate: ..., onUpgrade: ...).';

  @override
  String get lab6Q4 =>
      'Which methods are mandatory when extending SQLiteOpenHelper?';

  @override
  String get lab6A4 =>
      'onCreate(db) runs on the first creation and onUpgrade(db, oldVersion, newVersion) runs on a version bump; both are abstract. onDowngrade is optional. ▸ Flutter: the onCreate / onUpgrade callbacks of openDatabase().';

  @override
  String get lab6Q5 => 'Explain the logic of read and write.';

  @override
  String get lab6A5 =>
      'Write = validate the input, then insert with ContentValues and a row id returned; read = query() all rows, map each Cursor row to an object and refresh the list; clear = delete the table. ▸ Flutter: insert returns the new row id, query returns a List<Map>, deleteAll uses delete(table).';

  @override
  String get lab6Q6 => 'What are constants used for?';

  @override
  String get lab6A6 =>
      'static final/const names for the database, the table and every column avoid typos, keep the schema in one place and make refactoring safe. ▸ Flutter: static const members of the DbHelper class.';

  @override
  String get lab2Q1 => 'What is an Activity?';

  @override
  String get lab2A1 =>
      'A single screen of the application with its own lifecycle and layout, declared in AndroidManifest.xml. ▸ Flutter: a route/page managed by Navigator or go_router.';

  @override
  String get lab2Q2 => 'What is XML?';

  @override
  String get lab2A2 =>
      'A markup language that describes structured data as nested tags. ▸ Flutter: Dart code builds the same tree of objects.';

  @override
  String get lab2Q3 => 'What is XML used for in Android applications?';

  @override
  String get lab2A3 =>
      'Layouts (activity_main.xml), strings, colors, dimensions and the manifest — resources kept outside the code. ▸ Flutter: .arb files for text and Dart for layouts.';

  @override
  String get lab2Q4 => 'What is the TextView element responsible for?';

  @override
  String get lab2A4 =>
      'It displays read-only text on the screen. ▸ Flutter: the Text widget.';

  @override
  String get lab2Q5 =>
      'Where does the Second class point to the xml responsible for its Layout?';

  @override
  String get lab2A5 =>
      'Inside onCreate through setContentView(R.layout.second_activity). ▸ Flutter: the widget returned by the route\'s pageBuilder.';

  @override
  String get lab2Q6 =>
      'Where are the username and password stored in the application?';

  @override
  String get lab2A6 =>
      'In the EditText fields (R.id.edit_user / R.id.edit_password); their text is read when the Login button is pressed. ▸ Flutter: TextEditingController.text.';

  @override
  String get lab2Q7 => 'What are val and var variables in Kotlin?';

  @override
  String get lab2A7 =>
      'val declares an immutable read-only binding, var a mutable one. ▸ Flutter/Dart: final (immutable) versus var (mutable).';

  @override
  String get lab2Q8 => 'What is lateinit?';

  @override
  String get lab2A8 =>
      'A promise that a non-null property will be initialized later, before its first use; accessing it earlier throws. ▸ Flutter/Dart: late final with a lazy initializer.';
}
