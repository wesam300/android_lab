// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Android Labs Hub';

  @override
  String get appTagline =>
      'Пять лабораторных Android в одном современном приложении Flutter';

  @override
  String get homeTitle => 'Лабораторные';

  @override
  String get homeSubtitle =>
      'Откройте лабораторную. Каждая карточка связывает понятие Android с его аналогом во Flutter.';

  @override
  String get lab3Title => 'Лабораторная 3 · Фрагменты';

  @override
  String get lab3CardDesc => 'Три фрагмента, переключаемых в одном экране.';

  @override
  String get lab4Title => 'Лабораторная 4 · Intent Extras';

  @override
  String get lab4CardDesc => 'Два экрана, передающих данные друг другу.';

  @override
  String get lab5Title => 'Лабораторная 5 · Файлы и SharedPreferences';

  @override
  String get lab5CardDesc =>
      'Чтение и запись файла, затем сохранение данных ключ-значение.';

  @override
  String get lab6Title => 'Лабораторная 6 · SQLite';

  @override
  String get lab6CardDesc => 'Список базы данных с CRUD под паролем.';

  @override
  String get lab2Title => 'Лабораторная 2 · Вход';

  @override
  String get lab2CardDesc => 'Три попытки входа — потом вход блокируется.';

  @override
  String get loading => 'Загрузка…';

  @override
  String get emptyState => 'Здесь пока ничего нет';

  @override
  String get retry => 'Повторить';

  @override
  String get cancel => 'Отмена';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get ok => 'ОК';

  @override
  String get back => 'Назад';

  @override
  String get close => 'Закрыть';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get done => 'Готово';

  @override
  String get locked => 'Заблокировано';

  @override
  String get on => 'Вкл.';

  @override
  String get off => 'Выкл.';

  @override
  String errorGeneric(String error) {
    return 'Что-то пошло не так: $error';
  }

  @override
  String get study => 'Самопроверка';

  @override
  String get conceptMapping => 'Сопоставление понятий';

  @override
  String get showConcepts => 'Показать соответствие Android → Flutter';

  @override
  String get hideConcepts => 'Скрыть соответствие';

  @override
  String get password => 'Пароль';

  @override
  String get enterPassword => 'Введите пароль, чтобы продолжить';

  @override
  String get wrongPassword => 'Неверный пароль. Попробуйте ещё раз.';

  @override
  String get unlock => 'Разблокировать';

  @override
  String get lock => 'Заблокировать';

  @override
  String get lockAgain => 'Заблокировать снова';

  @override
  String get changePassword => 'Сменить пароль';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get confirmPassword => 'Подтвердите новый пароль';

  @override
  String get passwordsDoNotMatch => 'Новые пароли не совпадают.';

  @override
  String get passwordChanged => 'Пароль успешно изменён.';

  @override
  String get passwordDefaultHint => 'Пароль по умолчанию: admin';

  @override
  String get passwordEmpty => 'Новый пароль не может быть пустым.';

  @override
  String get studentsLabel => 'Студенты группы';

  @override
  String get groupNumberLabel => 'Номер группы';

  @override
  String get githubRepo => 'Открыть репозиторий GitHub';

  @override
  String get githubInvalid => 'Ссылка GitHub в настройках недействительна.';

  @override
  String get screenshotProtection => 'Защита от скриншотов (FLAG_SECURE)';

  @override
  String get secureOn => 'Скриншоты заблокированы через FLAG_SECURE.';

  @override
  String get secureOff => 'Защита от скриншотов выключена.';

  @override
  String get secureUnavailable =>
      'Защита от скриншотов доступна только на Android.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsSubtitle =>
      'Эти значения заменяют значения по умолчанию и сохраняются между запусками.';

  @override
  String get settingsStudents => 'Студенты (через запятую)';

  @override
  String get settingsStudentsHint => 'например, Али, Сара, Омар';

  @override
  String get settingsGroup => 'Номер группы';

  @override
  String get settingsGithub => 'Ссылка на репозиторий GitHub';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeSystem => 'Системная';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Как в системе';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsLanguageRu => 'Русский';

  @override
  String get settingsSaved => 'Настройки сохранены.';

  @override
  String get settingsInvalidUrl => 'Введите корректный URL https://.';

  @override
  String get settingsReset => 'Сбросить настройки';

  @override
  String get lab2Subtitle => 'Activity ↔ маршрут';

  @override
  String get lab2Authorization => 'Авторизация';

  @override
  String get lab2User => 'Пользователь';

  @override
  String get lab2UserHint => 'введите имя';

  @override
  String get lab2PasswordHint => 'введите пароль';

  @override
  String get lab2Login => 'Войти';

  @override
  String lab2AttemptsCount(int count) {
    return 'Осталось попыток: $count';
  }

  @override
  String get lab2WrongData => 'Неверные данные!';

  @override
  String get lab2Blocked => 'Вход заблокирован!!!';

  @override
  String get lab2LoggedIn => 'Вход выполнен!';

  @override
  String get lab2Success => 'Вы успешно вошли!';

  @override
  String get lab2SecondNote =>
      'Android: это активность Second, которая открывается через startActivity(intent) после верного входа.';

  @override
  String get lab2SecondDetail =>
      'Android: MainActivity проверяет логин и пароль и выполняет startActivity(Intent(this, Second::class.java)). Здесь тот же переход — context.push(Routes.lab2Success), а кнопка «Назад» — это finish().';

  @override
  String get lab2Logout => 'Выйти';

  @override
  String get lab2CredentialsHint => 'Демо-данные: admin / admin';

  @override
  String get lab3Subtitle => 'Фрагмент ↔ Виджет';

  @override
  String get lab3First => 'Первый';

  @override
  String get lab3Second => 'Второй';

  @override
  String get lab3Third => 'Третий';

  @override
  String get lab3Toggle => 'Переключить';

  @override
  String get lab3Fragment1 => 'Фрагмент 1';

  @override
  String get lab3Fragment2 => 'Фрагмент 2';

  @override
  String get lab3Fragment3 => 'Фрагмент 3';

  @override
  String get lab3Fragment1Body =>
      'Первый фрагмент. В Android это представление находится внутри FragmentContainerView.';

  @override
  String get lab3Fragment2Body =>
      'Второй фрагмент. Одновременно к контейнеру прикреплён только один фрагмент.';

  @override
  String get lab3Fragment3Body =>
      'Третий фрагмент. Он показывает город, где находится кампус, — Санкт-Петербург.';

  @override
  String get lab3CityLabel => 'Город';

  @override
  String get lab3CityName => 'Санкт-Петербург';

  @override
  String get lab3CityNote => 'ТРЦ «Охта», 4 этажа · 259 точек доступа';

  @override
  String get lab3AndroidNote =>
      'Android: три кнопки вызывают supportFragmentManager.commit { replace(R.id.container, fragment) }.';

  @override
  String get lab3ToggleNote =>
      'Кнопка «Переключить» перебирает все три фрагмента одним нажатием.';

  @override
  String get conceptFragment => 'Фрагмент → Виджет';

  @override
  String get conceptFragmentDesc =>
      'Фрагмент — это переиспользуемая, самодостаточная часть интерфейса. Во Flutter ту же роль выполняет виджет, который можно перемещать по дереву.';

  @override
  String get conceptContainer => 'FragmentContainerView → AnimatedSwitcher';

  @override
  String get conceptContainerDesc =>
      'FragmentContainerView — это контейнер, содержащий ровно один фрагмент. AnimatedSwitcher подменяет дочерний виджет и анимирует переход.';

  @override
  String get conceptCommit =>
      'supportFragmentManager.commit { replace() } → setState';

  @override
  String get conceptCommitDesc =>
      'commit() применяет транзакцию фрагмента. Во Flutter вы вызываете setState (или провайдер Riverpod), и фреймворк перестраивает поддерево.';

  @override
  String get conceptFragmentState => 'FragmentManager → управление состоянием';

  @override
  String get conceptFragmentStateDesc =>
      'FragmentManager хранит стек фрагментов. Во Flutter эту роль играют Navigator, go_router или провайдер Riverpod.';

  @override
  String get lab4Subtitle => 'Intent ↔ аргументы Navigator';

  @override
  String get lab4Screen1 => 'Экран 1';

  @override
  String get lab4Screen2 => 'Экран 2';

  @override
  String get lab4Screen3 => 'Экран 3';

  @override
  String get lab4Field1 => 'Первый текст (данные из Intent)';

  @override
  String get lab4Field2 => 'Второй текст (обязательное поле по заданию)';

  @override
  String get lab4FieldCity => 'Город (отправляется на экран 3)';

  @override
  String get lab4CityTitle => 'Полученный город';

  @override
  String get lab4CityName => 'Санкт-Петербург';

  @override
  String get lab4EmptyCity =>
      'Введите название города перед отправкой на экран 3.';

  @override
  String get lab4TargetLabel => 'Отправить данные на:';

  @override
  String get lab4SendTo3 => 'Отправить на экран 3';

  @override
  String get lab4Send => 'Отправить';

  @override
  String get lab4SendBack => 'Отправить назад';

  @override
  String get lab4Exit => 'Выход';

  @override
  String get lab4ArgsLabel => 'Intent Extras (аргументы маршрута)';

  @override
  String get lab4Received => 'Получено с экрана 1';

  @override
  String get lab4Returned => 'Текст, возвращённый экраном 2';

  @override
  String get lab4ReturnedEmpty =>
      'Пока ничего не возвращено — используйте поле ниже на экране 2.';

  @override
  String get lab4FlowTitle => 'Поток данных';

  @override
  String get lab4FlowCaption1 => 'putExtra → аргументы маршрута';

  @override
  String get lab4FlowCaption2 => 'pop(result) → onActivityResult';

  @override
  String lab4ExtraItem(int index) {
    return 'Дополнительные данные #$index';
  }

  @override
  String get lab4FlowStep1 => 'Экран 1';

  @override
  String get lab4FlowStep2 => 'Экран 2';

  @override
  String get lab4FlowStep3 => 'Экран 1';

  @override
  String get lab4FlowNote =>
      'putExtra → аргументы Navigator · onActivityResult → Navigator.pop(result)';

  @override
  String get lab4EmptyInput => 'Введите текст перед отправкой.';

  @override
  String get lab4Sent => 'Отправлено на экран 2.';

  @override
  String get lab4TeamNote => 'Участники группы';

  @override
  String get lab5Subtitle => 'Внутреннее хранилище и SharedPreferences';

  @override
  String get lab5NoActionBar =>
      'ActionBar Android скрыт: экран использует собственный заголовок.';

  @override
  String get lab5FileTitle => 'Внутренний файл · test.txt';

  @override
  String get lab5FileHint => 'Введите текст для записи в test.txt';

  @override
  String get lab5Write => 'Записать';

  @override
  String get lab5Read => 'Прочитать';

  @override
  String get lab5FileLabel => 'Содержимое файла (с прокруткой)';

  @override
  String get lab5FileEmptyHint =>
      'Нажмите «Прочитать», чтобы загрузить test.txt.';

  @override
  String get lab5Written => 'test.txt успешно записан.';

  @override
  String get lab5ReadDone => 'test.txt успешно прочитан.';

  @override
  String get lab5Missing =>
      'Файла test.txt ещё нет. Сначала запишите что-нибудь.';

  @override
  String get lab5EmptyFile => 'Файл test.txt существует, но пуст.';

  @override
  String get lab5EnterText => 'Сначала введите текст.';

  @override
  String get lab5PrefsTitle => 'SharedPreferences';

  @override
  String get lab5Passview => 'Passview (пароль)';

  @override
  String get lab5PassviewHint =>
      'Сохраняется автоматически и используется для блокировки защищённой области.';

  @override
  String get lab5AutoSaved => 'Сохранено автоматически.';

  @override
  String get lab5ShowPassword => 'Показать пароль';

  @override
  String get lab5HidePassword => 'Скрыть пароль';

  @override
  String get lab5Name => 'Имя';

  @override
  String get lab5Age => 'Возраст';

  @override
  String get lab5City => 'Город';

  @override
  String get lab5ProfileTitle => 'Сохранённый профиль';

  @override
  String get lab5ProfileEmpty =>
      'Введите имя, возраст и город, затем перезапустите приложение, чтобы увидеть их здесь.';

  @override
  String lab5Profile(String name, String age, String city) {
    return 'Имя: $name, возраст: $age, город: $city';
  }

  @override
  String get lab5AgeInvalid => 'Возраст должен быть целым числом.';

  @override
  String get lab5SavedProfile => 'Профиль сохранён.';

  @override
  String get lab5ProtectedTitle => 'Защищённая паролем область';

  @override
  String get lab5LockedBody =>
      'Область заблокирована. Используйте пароль Passview выше.';

  @override
  String get lab5UnlockedTitle => 'Конфиденциальная область';

  @override
  String get lab5Confidential => 'Конфиденциальная информация';

  @override
  String get lab5ConfidentialHint =>
      'Сохраняется в SharedPreferences, пока область разблокирована.';

  @override
  String get lab5ConfidentialSaved => 'Конфиденциальная информация сохранена.';

  @override
  String get lab5ConfidentialEmpty =>
      'Пока нет сохранённой конфиденциальной информации.';

  @override
  String get lab6Subtitle => 'SQLite ↔ sqflite';

  @override
  String get lab6LockedTitle => 'Заблокировано';

  @override
  String get lab6LockedBody =>
      'Форма ввода защищена паролем, хранящимся в SharedPreferences.';

  @override
  String get lab6Name => 'Имя';

  @override
  String get lab6Surname => 'Фамилия';

  @override
  String get lab6Write => 'Записать';

  @override
  String get lab6Read => 'Прочитать';

  @override
  String get lab6Clear => 'Очистить';

  @override
  String get lab6FormTitle => 'peopleList · вставка';

  @override
  String get lab6ListTitle => 'peopleList · записи';

  @override
  String get lab6Schema =>
      '_id INTEGER PRIMARY KEY AUTOINCREMENT · name TEXT · surname TEXT · version 1';

  @override
  String get lab6Required => 'Имя и фамилия обязательны.';

  @override
  String get lab6Inserted => 'Запись добавлена.';

  @override
  String get lab6Empty => 'База данных пуста';

  @override
  String get lab6Cleared => 'Все записи удалены.';

  @override
  String get lab6ConfirmTitle => 'Очистить всю таблицу?';

  @override
  String get lab6ConfirmBody =>
      'Все строки peopleList будут удалены. Это нельзя отменить.';

  @override
  String lab6RecordCount(int count) {
    return 'Записей: $count';
  }

  @override
  String get lab6SwipeHint =>
      'Смахните строку до конца, чтобы удалить только эту запись.';

  @override
  String get lab6DeleteRecord => 'Удалить запись';

  @override
  String get lab6EditRecord => 'Изменить запись';

  @override
  String get lab6EditTitle => 'Изменение записи';

  @override
  String get lab6Update => 'Сохранить изменения';

  @override
  String get lab6Updated => 'Запись обновлена.';

  @override
  String get lab6ExtraTitle =>
      'Дополнительно · одно значение SharedPreferences';

  @override
  String get lab6ExtraKey => 'Ключ';

  @override
  String get lab6ExtraValue => 'Значение';

  @override
  String get lab6ExtraSave => 'Сохранить значение';

  @override
  String lab6ExtraSaved(String key, String value) {
    return 'Сохранено $key = $value. Значение переживёт перезапуск приложения.';
  }

  @override
  String get lab6ExtraEmpty => 'Дополнительное значение ещё не сохранено.';

  @override
  String get lab6ExtraRequired => 'Ключ и значение обязательны.';

  @override
  String get lab6PasswordHint =>
      'Хранится в SharedPreferences · по умолчанию: admin';

  @override
  String get studyTitle => 'Самопроверка';

  @override
  String get studySubtitle =>
      'Вопросы из методички, каждый — с аналогом во Flutter.';

  @override
  String get studyModeCards => 'Карточки';

  @override
  String get studyModeQuiz => 'Викторина';

  @override
  String get studyShowAnswer => 'Показать ответ';

  @override
  String get studyHideAnswer => 'Скрыть ответ';

  @override
  String get studyAnswer => 'Ответ';

  @override
  String get studyReveal => 'Ответить';

  @override
  String get studyNext => 'Далее';

  @override
  String get studyPrev => 'Назад';

  @override
  String get studyKnown => 'Знаю';

  @override
  String get studyStillLearning => 'Ещё учу';

  @override
  String studyProgress(int current, int total) {
    return '$current из $total';
  }

  @override
  String studyKnownCount(int known, int total) {
    return 'Знаю: $known из $total';
  }

  @override
  String get lab3Q1 => 'Что такое фрагмент?';

  @override
  String get lab3A1 =>
      'Фрагмент — это переиспользуемая, самодостаточная часть интерфейса с собственной разметкой и жизненным циклом, размещаемая в Activity. ▸ Flutter: виджет.';

  @override
  String get lab3Q2 => 'Как создаётся фрагмент?';

  @override
  String get lab3A2 =>
      'Наследованием от Fragment (или FragmentContainerView в XML + класс Fragment) и созданием экземпляра, обычно с аргументами через Bundle. ▸ Flutter: создать экземпляр класса виджета напрямую или передать параметры в маршрут.';

  @override
  String get lab3Q3 => 'Как отображается фрагмент?';

  @override
  String get lab3A3 =>
      'Через supportFragmentManager.commit { replace(containerId, fragment) }, где containerId — id FragmentContainerView. ▸ Flutter: вернуть виджет из build() или подменить его внутри AnimatedSwitcher.';

  @override
  String get lab3Q4 => 'Что такое FragmentContainerView?';

  @override
  String get lab3A4 =>
      'Контейнер в разметке Activity, хранящий ровно один фрагмент; цель каждой транзакции replace(). ▸ Flutter: дочерний слот AnimatedSwitcher.';

  @override
  String get lab3Q5 => 'Для чего нужен supportFragmentManager?';

  @override
  String get lab3A5 =>
      'Он управляет транзакциями фрагментов и стеком (commit, replace, addToBackStack), позволяя добавлять, удалять и отменять фрагменты. ▸ Flutter: Navigator / go_router / провайдер состояния.';

  @override
  String get lab4Q1 => 'Что такое Activity?';

  @override
  String get lab4A1 =>
      'Отдельный экран с собственным жизненным циклом, которым управляет система Android и который объявлен в манифесте. ▸ Flutter: маршрут или страница под управлением Navigator либо go_router.';

  @override
  String get lab4Q2 => 'Как создаётся Activity?';

  @override
  String get lab4A2 =>
      'Объявить в AndroidManifest.xml, наследовать AppCompatActivity и вызвать setContentView(R.layout.x). ▸ Flutter: добавить GoRoute и построить виджет страницы.';

  @override
  String get lab4Q3 => 'Как переходят между Activity?';

  @override
  String get lab4A3 =>
      'Явным Intent: startActivity(intent) — и startActivityForResult(...), когда нужен ответ. ▸ Flutter: context.push() и pop(result).';

  @override
  String get lab4Q4 => 'Как передаются данные?';

  @override
  String get lab4A4 =>
      'intent.putExtra(key, value) у отправителя и getStringExtra(key) у получателя; ответ приходит через Intent результата. ▸ Flutter: аргументы маршрута (extra:) и Navigator.pop(result).';

  @override
  String get lab5Q1 => 'Что такое ConstraintLayout?';

  @override
  String get lab5A1 =>
      'Разметка, размещающая дочерние элементы по ограничениям относительно родителя или других видов вместо жёсткой вложенности: цепочки, направляющие, bias. ▸ Flutter: Row/Column/Stack плюс Expanded, Spacer и выравнивание.';

  @override
  String get lab5Q2 => 'Что такое View и какие есть примеры?';

  @override
  String get lab5A2 =>
      'View — базовый класс каждого визуального элемента на экране. Примеры: TextView, EditText, Button, ImageView. ▸ Flutter: Widget — Text, TextField, ElevatedButton, Image.';

  @override
  String get lab5Q3 => 'Какие средства используются для работы с файлами?';

  @override
  String get lab5A3 =>
      'File / FileOutputStream / InputStream, context.openFileInput и openFileOutput, а также use { } в Kotlin для безопасного закрытия потоков. ▸ Flutter: dart:io File плюс path_provider для приватного каталога приложения.';

  @override
  String get lab5Q4 => 'Что делает use { } в Kotlin?';

  @override
  String get lab5A4 =>
      'Открывает Closeable, выполняет блок и всегда закрывает ресурс, даже при исключении. ▸ Flutter: аналог не нужен — dart:io закрывает файл автоматически.';

  @override
  String get lab5Q5 => 'Для чего нужны ресурсы?';

  @override
  String get lab5A5 =>
      'Они держат строки, цвета, размеры и drawable вне кода, чтобы их можно было переводить и настраивать — res/values/strings.xml и его вариант -ru. ▸ Flutter: файлы .arb с flutter gen-l10n.';

  @override
  String get lab5Q6 => 'Что такое SharedPreferences и как это работает?';

  @override
  String get lab5A6 =>
      'Хранилище ключ-значение на основе XML в приватном каталоге приложения: чтение через getAll() и getXxx(), запись через edit().putXxx().apply(). ▸ Flutter: пакет shared_preferences.';

  @override
  String get lab5Q7 => 'Для чего нужен View Binding?';

  @override
  String get lab5A7 =>
      'Он заменяет findViewById сгенерированными типобезопасными ссылками на виды, избегая null и устаревших id. ▸ Flutter: аналог не нужен — вы храните ссылки на виджеты или используете провайдеры состояния.';

  @override
  String get lab6Q1 => 'Зачем нужен SQLiteOpenHelper?';

  @override
  String get lab6A1 =>
      'Он управляет открытием базы, созданием при первом использовании и обновлением при изменении схемы, а также транзакциями. ▸ Flutter: пакет sqflite.';

  @override
  String get lab6Q2 => 'Какая информация нужна для создания таблицы?';

  @override
  String get lab6A2 =>
      'Имя таблицы, столбцы с типами и ограничениями — например _id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, surname TEXT. ▸ Flutter: тот же CREATE TABLE через rawInsert().';

  @override
  String get lab6Q3 => 'Зачем нужен номер версии базы данных?';

  @override
  String get lab6A3 =>
      'Он сравнивается с сохранённой версией при открытии; несовпадение вызывает onUpgrade, чтобы перенести данные пользователя без потерь. ▸ Flutter: openDatabase(path, version: 1, onCreate: ..., onUpgrade: ...).';

  @override
  String get lab6Q4 =>
      'Какие методы обязательны при наследовании SQLiteOpenHelper?';

  @override
  String get lab6A4 =>
      'onCreate(db) вызывается при первом создании, onUpgrade(db, oldVersion, newVersion) — при смене версии; оба абстрактные. onDowngrade необязателен. ▸ Flutter: колбэки onCreate и onUpgrade у openDatabase().';

  @override
  String get lab6Q5 => 'Объясните логику чтения и записи.';

  @override
  String get lab6A5 =>
      'Запись = проверить ввод, затем вставить через ContentValues и получить id строки; чтение = query() всех строк, преобразование каждой строки Cursor в объект и обновление списка; очистка = delete таблицы. ▸ Flutter: insert возвращает id новой строки, query — List<Map>, deleteAll использует delete(table).';

  @override
  String get lab6Q6 => 'Для чего используются константы?';

  @override
  String get lab6A6 =>
      'static final/const имена для базы, таблицы и каждого столбца исключают опечатки, держат схему в одном месте и делают рефакторинг безопасным. ▸ Flutter: static const члены класса DbHelper.';

  @override
  String get lab2Q1 => 'Что такое Activity?';

  @override
  String get lab2A1 =>
      'Отдельный экран приложения с собственным жизненным циклом и разметкой, объявленный в AndroidManifest.xml. ▸ Flutter: маршрут/страница, которой управляют Navigator или go_router.';

  @override
  String get lab2Q2 => 'Что такое XML?';

  @override
  String get lab2A2 =>
      'Разметочный язык, описывающий структурированные данные вложенными тегами. ▸ Flutter: дерево объектов, собираемое кодом на Dart.';

  @override
  String get lab2Q3 => 'Для чего используется XML в приложениях Android?';

  @override
  String get lab2A3 =>
      'Разметки (activity_main.xml), строки, цвета, размеры и манифест — ресурсы вне кода. ▸ Flutter: файлы .arb для текста и Dart для макетов.';

  @override
  String get lab2Q4 => 'За что отвечает элемент TextView?';

  @override
  String get lab2A4 =>
      'Отображает текст только для чтения. ▸ Flutter: виджет Text.';

  @override
  String get lab2Q5 => 'К какому xml-файлу разметки относится класс Second?';

  @override
  String get lab2A5 =>
      'В onCreate через setContentView(R.layout.second_activity). ▸ Flutter: виджет, возвращаемый pageBuilder маршрута.';

  @override
  String get lab2Q6 => 'Где хранятся имя пользователя и пароль в приложении?';

  @override
  String get lab2A6 =>
      'В полях EditText (R.id.edit_user / R.id.edit_password); их текст читается при нажатии кнопки Login. ▸ Flutter: свойство TextEditingController.text.';

  @override
  String get lab2Q7 => 'Чем отличаются переменные val и var в Kotlin?';

  @override
  String get lab2A7 =>
      'val объявляет неизменяемую (только для чтения) переменную, var — изменяемую. ▸ Flutter/Dart: final и var.';

  @override
  String get lab2Q8 => 'Что такое lateinit?';

  @override
  String get lab2A8 =>
      'Обещание инициализировать не-null свойство позже, до первого использования; при раннем обращении будет ошибка. ▸ Flutter/Dart: late final с ленивой инициализацией.';
}
