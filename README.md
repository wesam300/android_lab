# Android Labs Hub

A single, professional Flutter application that reimplements **Android Labs 2–6**
(Login with attempts, Fragments, Intent Extras, Files & SharedPreferences,
SQLite) as five separate modules opened from a card-based home screen.

Everything the lab sheets require is preserved — including the "extra tasks" —
and every user-visible string comes from an `.arb` file (the Flutter
counterpart of `res/values/strings.xml`), with full **English + Russian**
localization (no Arabic anywhere).

| | |
|---|---|
| Platform | Android, `minSdk = 26` (Android 8.0) |
| Flutter | 3.41.x / Dart 3.11 (null safety) |
| Architecture | Riverpod 2 (state) + go_router 16 (navigation) |
| Theming | Material 3, light + dark, seeded palette |
| Native code | One `MethodChannel` in `MainActivity.kt` for `FLAG_SECURE` |

> 📖 **Screen-by-screen + code walkthrough:** open [`app_guide.html`](app_guide.html)
> in any browser — it explains every screen, every button, the exact file/line
> that implements it, its Android counterpart, and quick recipes for modifying
> anything (in Arabic).

---

## 1. What is inside

### Home screen
Card grid (1/2/3 columns depending on width) with a staggered entrance,
per-lab Hero icons, a **Done** badge for labs you already opened, a link to
**Settings**, and one card per lab.

### Lab 2 · Login — `lib/features/lab2_login/`
* **Authorization** card with `User` + `Password` fields and a **Login** button
  — the `MainActivity` / `edit_user` / `edit_password` / `button_login`
  counterpart.
* Correct credentials (**`admin` / `admin`**) show *"Login completed!"* and
  open the **Second** screen (*"You have successfully logged in!"*), which also
  lists the group students.
* Wrong **or empty** input shows *"Wrong data!"*, reveals the attempts counter
  and decrements it (`numberOfRemainingLoginAttempts`).
* After **3 failures** the Login button and both fields are disabled and the
  red *"The entrance is blocked!!!"* banner appears.
* Self-test screen with the 8 questions of the lab sheet (each answer includes
  its Flutter counterpart).

### Lab 3 · Fragments — `lib/features/lab3_fragments/`
* **First / Second** buttons switch the content area between two fragments,
  implemented with `AnimatedSwitcher` (the `FragmentContainerView` +
  `commit { replace() }` counterpart).
* Extra **Toggle** button flips between both fragments with a single tap.
* **Fragment 1** = the group students, **Fragment 2** = the group number
  (editable from Settings).
* **FLAG_SECURE screenshot ban** through a `MethodChannel` handled in
  `MainActivity.kt` — enabled automatically while the screen is open (no
  deprecated packages, no `flutter_secure_storage` misuse).
* Collapsible **Concept Mapping** card:
  `Fragment ↔ Widget`, `FragmentContainerView ↔ AnimatedSwitcher`,
  `commit { replace() } ↔ setState`, `FragmentManager ↔ state management`.

### Lab 4 · Intent Extras — `lib/features/lab4_intent/`
* **Screen 1 → Screen 2 or Screen 3** with Navigator route arguments (the
  `intent.putExtra` counterpart). Two input fields, the **extra field is
  mandatory** — an empty input shows a `SnackBar` instead of navigating.
* **Destination chips**: choose which screen receives the data — Screen 2 or
  the new **Screen 3** (city screen).
* **Screen 3** (new): shows all three extras plus the **city** (`Saint
  Petersburg` default), with a big city banner and a value-return field.
* **Screen 2** displays both texts, plus a field that returns a value with
  `Navigator.pop(result)` (the `setResult` + `finish()` counterpart).
* **Exit** button on Screen 2 and Screen 3.
* Screen 2 also shows the group students.
* **"Open GitHub Repo"** `url_launcher` button; the URL is read from Settings.
* Data-flow strip diagram: `putExtra → route arguments → pop(result) →
  onActivityResult`.

### Lab 5 · Files & SharedPreferences — `lib/features/lab5_files_prefs/`
* **Internal file** `test.txt` written/read with `path_provider` +
  `dart:io`; scrollable output area; `SnackBar` errors for *missing file* and
  *empty text*.
* **Passview** password field with show/hide — auto-saved while typing and
  auto-filled when the screen opens (including after returning from the
  background).
* **Name / Age / City** card with safe `int` parsing (invalid age → inline
  error, the value is never stored as a broken int). The new **City** field
  auto-saves to `SharedPreferences` under `keyProfileCity` and shows up in the
  saved-profile preview.
* **Password-protected confidential area**: correct password unlocks it,
  wrong password shows a clear message **and a shake animation**.
* Group students shown on screen.
* **No ActionBar** — the screen uses the shared custom `Header`
  (`LabScaffold`).

### Lab 6 · SQLite — `lib/features/lab6_sqlite/`
* Database `peopleListDB.db`, table `peopleList`
  (`_id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, surname TEXT`),
  version `1`.
* `DbHelper` class with `onCreate` / `onUpgrade` and `static const` constants
  (the `SQLiteOpenHelper` counterpart).
* **Write** inserts a row and then **clears the fields**.
* **Read** shows all records, or **"Database is empty"**.
* **Edit** — tap the ✎ icon on any row to change its name/surname in a dialog.
* **Clear** asks for confirmation first.
* Input validation (both fields required).
* `ListView` with **swipe-to-delete** for a single record.
* Password protection, default **`admin`**, with a **Change Password**
  dialog (old / new / confirm) and a lock → unlock → re-lock scenario.
* **FLAG_SECURE is enabled only while this screen is open** (same
  `MethodChannel` as Lab 3).
* Extra field + button that saves a key/value to `SharedPreferences` and
  survives an app restart.
* Group students shown; **custom Header** instead of an ActionBar.

### Study screen (one per lab)
`Self-Test` button in every lab header opens a review screen with
* expandable question/answer cards, and
* a **quiz / flashcard mode** — every answer explicitly includes the Flutter
  counterpart (`▸ Flutter: ...`).

### Settings — `lib/features/settings/`
Students, group number, GitHub link, theme toggle (System / Light / Dark) and
language toggle (Device default / English / Русский) — all persisted in
`SharedPreferences` immediately.

---

## 2. Android → Flutter mapping

| Android concept | Where it lives in this app |
|---|---|
| `res/values/strings.xml` (+ `-ru`) | `lib/l10n/app_en.arb`, `lib/l10n/app_ru.arb` + `flutter gen-l10n` |
| `Activity` / `FragmentActivity` | A `GoRoute` page (`lib/app/router.dart`) |
| Login `MainActivity` + `Second` activity | `Lab2Screen` + `Lab2SuccessScreen` (`lib/features/lab2_login/`) |
| `numberOfRemainingLoginAttempts` / locked button | `_remaining` / `_blocked` in `lab2_screen.dart` |
| `AndroidManifest.xml` `<activity>` entries | The route table in `lib/app/router.dart` |
| `Fragment` | A stateful widget (e.g. `_FragmentOne` / `_FragmentTwo`) |
| `FragmentContainerView` | `AnimatedSwitcher` in `lib/features/lab3_fragments/lab3_screen.dart` |
| `supportFragmentManager.commit { replace() }` | `setState` that changes the active child |
| `FragmentManager` back stack | `go_router` / `Navigator` |
| `Intent` + `startActivity()` | `context.push('/lab4/screen2', extra: ...)` |
| `intent.putExtra(key, value)` / `getStringExtra(key)` | `Lab4Arguments` route extra (`lib/features/lab4_intent/lab4_arguments.dart`) |
| `startActivityForResult` + `onActivityResult` | `await context.push<String>(...)` + `Navigator.pop(result)` |
| Implicit `Intent(ACTION_VIEW)` | `url_launcher` (`launchUrl`) |
| `SharedPreferences` + `edit().putXxx().apply()` | `shared_preferences` behind `KeyValueStore` (`lib/core/services/key_value_store.dart`) |
| `context.openFileOutput("test.txt", MODE_PRIVATE)` | `File(...).writeAsString()` in `lib/core/services/file_service.dart` |
| `context.openFileInput("test.txt")` | `File(...).readAsString()` in the same service |
| `SQLiteOpenHelper` | `DbHelper` (`lib/features/lab6_sqlite/data/db_helper.dart`) |
| `onCreate(db)` / `onUpgrade(db, old, new)` | The `onCreate` / `onUpgrade` callbacks of `openDatabase()` |
| `SQLiteDatabase.insert/query/update/delete` | `db.insert`, `db.query`, `db.update`, `db.delete` in `DbHelper` |
| `Cursor` row mapping | `Person.fromRow(Map<String, Object?>)` |
| `View Binding` | Not needed — widget references are held directly / by providers |
| `ViewModel` / `LiveData` | Riverpod `Notifier` + `NotifierProvider` (`lib/app/providers.dart`) |
| `ConstraintLayout` | `Row` / `Column` / `Stack` + `Expanded`, `Spacer`, alignment |
| `TextView` / `EditText` / `Button` | `Text` / `TextField` / `FilledButton` |
| `window.setFlags(FLAG_SECURE)` | `MainActivity.kt` MethodChannel `setSecure` + `ScreenshotGuard` |
| `AlertDialog` | `AlertDialog` / `showDialog` (e.g. `ChangePasswordDialog`) |
| `Snackbar` | `SnackBar` via `ScaffoldMessenger` |
| `ActionBar` / `Toolbar` | Custom gradient `Header` in `LabScaffold` |
| `res/values/styles.xml` (themes) | `lib/app/theme.dart` (Material 3 light + dark) |
| Kotlin `static const` / `companion object` | Dart `static const` (`AppConstants`, `DbHelper`) |

---

## 3. Project layout

```
lib/
├── app/                 # app root, providers, router, theme
├── core/
│   ├── constants/       # routes, keys, defaults (non-translatable)
│   ├── models/          # AppSettings
│   ├── services/        # prefs, password, files, screenshot guard, KeyValueStore
│   ├── utils/           # context.l10n extension, debouncer
│   └── widgets/         # LabScaffold, SectionCard, StudyScreen, ...
├── features/
│   ├── home/            # card launcher
│   ├── lab2_login/      # + study/ (authorization with 3 attempts)
│   ├── lab3_fragments/  # + study/
│   ├── lab4_intent/     # + study/
│   ├── lab5_files_prefs/# + study/
│   ├── lab6_sqlite/     # + study/ + data/db_helper.dart
│   └── settings/
└── l10n/                # app_en.arb, app_ru.arb, generated/
```

---

## 4. Running it

```bash
flutter pub get
flutter gen-l10n          # regenerates lib/l10n/generated from the .arb files
flutter run               # on a connected device or emulator
```

> **Note for this machine:** the project folder contains Cyrillic characters,
> which the Java-based Gradle wrapper cannot load when the system code page is
> Arabic. `flutter run` therefore must be launched from the ASCII junction
> **`D:\Mster\android_labs_hub`** (a directory junction to this folder — the
> code is identical). A release APK can also be built from
> `C:\Users\Wesam\AppData\Local\Temp\opencode\android_labs_hub`.

Quality gates:

```bash
flutter analyze           # flutter_lints, must report "No issues found!"
flutter test              # 31 tests
flutter build apk --release
```

Tests included:

| File | Covers |
|---|---|
| `test/db_helper_test.dart` | `DbHelper` schema, `onCreate`, `onUpgrade`, insert/read/update/delete/clear (`sqflite_common_ffi`) |
| `test/password_service_test.dart` | default `admin`, change, verify, blank/whitespace handling |
| `test/lab2_widget_test.dart` | correct login opens the Second screen, wrong/empty input decrements attempts, 3 failures block the button |
| `test/lab3_widget_test.dart` | First/Second fragment replacement + the extra Toggle |
| `test/lab4_widget_test.dart` | extras passed to Screen 2/3, value returned to Screen 1, city extra + mandatory city |
| `test/lab5_widget_test.dart` | saved profile has a City field that persists to SharedPreferences |
| `test/overflow_test.dart` | every screen rendered in EN and RU at 320 px width — no horizontal overflow |
| `test/widget_test.dart` | home screen renders the five lab cards |

---

## 5. Localization

* `l10n.yaml` → `template-arb-file: app_en.arb`, output in
  `lib/l10n/generated`, `nullable-getter: false`.
* English is the template; **Russian** is the second language (both Latin and
  Cyrillic glyphs come from the platform font, so no font is downloaded).
* **There is no hardcoded UI text** — every label, hint, error and study
  question comes from `AppLocalizations` through `context.l10n`.
* After editing any `.arb` file, re-run `flutter gen-l10n`.

---

## 6. Security note (important)

`SharedPreferences` (and therefore this app's password, Passview value and
confidential text) is **not secure storage**.

* On Android it is a plain XML file in the app's private directory. It is
  readable with root access, through `adb backup` on older devices, and from
  any backup/extraction of the app data.
* It must never hold real credentials, tokens or personal secrets.

This is a deliberate constraint of the lab sheet (it requires
`SharedPreferences`), so the code keeps the storage **abstract**:

* `PasswordService` is an **abstract class** (`lib/core/services/password_service.dart`)
  with a `KeyValuePasswordService` implementation;
* all reads/writes go through the `KeyValueStore` interface
  (`lib/core/services/key_value_store.dart`), whose production implementation
  is `SharedPreferencesStore`.

To upgrade without touching feature code, add `flutter_secure_storage` and
swap the implementation:

```yaml
dependencies:
  flutter_secure_storage: ^9.2.2
```

```dart
class SecureKeyValueStore implements KeyValueStore { /* ... */ }

// main.dart
ProviderScope(
  overrides: [
    keyValueStoreProvider.overrideWithValue(await SecureKeyValueStore.open()),
  ],
  child: const AndroidLabsHubApp(),
)
```

Everything else — the study screens, the UI and the `DbHelper` — keeps working
unchanged because no widget ever imports `shared_preferences` directly.

**Screenshot protection** (`FLAG_SECURE`) is the other security feature: it is
applied natively in `MainActivity.kt` through a `MethodChannel`, so screenshots
and screen recording are blocked while Lab 3 or Lab 6 is on top, and released
as soon as you leave those screens.
