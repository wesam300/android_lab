/// Immutable snapshot of everything the user can edit from Settings.
///
/// Android counterpart: the values normally read from `strings.xml`
/// (`@string/group_number` etc.) with `SharedPreferences` overrides.
class AppSettings {
  const AppSettings({
    required this.students,
    required this.groupNumber,
    required this.githubUrl,
  });

  final String students;
  final String groupNumber;
  final String githubUrl;

  List<String> get studentList => students
      .split(',')
      .map((String e) => e.trim())
      .where((String e) => e.isNotEmpty)
      .toList(growable: false);

  AppSettings copyWith({String? students, String? groupNumber, String? githubUrl}) =>
      AppSettings(
        students: students ?? this.students,
        groupNumber: groupNumber ?? this.groupNumber,
        githubUrl: githubUrl ?? this.githubUrl,
      );
}
