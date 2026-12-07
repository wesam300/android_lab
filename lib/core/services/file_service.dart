import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../constants/app_constants.dart';

/// Result of reading the internal text file.
enum FileReadStatus { success, missing, empty }

class FileReadResult {
  const FileReadResult(this.status, this.content);

  final FileReadStatus status;
  final String content;
}

/// Reads and writes `test.txt` inside the application-private directory.
///
/// Android counterpart: `Context.openFileInput` / `openFileOutput` with
/// `MODE_PRIVATE` (Internal Storage), implemented in Kotlin with
/// `File(path, name).bufferedReader()` + `use { }`.
abstract class FileService {
  /// Directory that plays the role of the app's Internal Storage folder.
  Future<String> directoryPath();

  Future<FileReadResult> read();

  Future<void> write(String content);
}

class AppFileService implements FileService {
  AppFileService({Future<Directory> Function()? documentsDirectory})
      : _documentsDirectory = documentsDirectory ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _documentsDirectory;

  Future<File> _file() async {
    final Directory dir = await _documentsDirectory();
    return File(p.join(dir.path, AppConstants.testFileName));
  }

  @override
  Future<String> directoryPath() async => (await _documentsDirectory()).path;

  @override
  Future<FileReadResult> read() async {
    final File file = await _file();
    if (!await file.exists()) {
      return const FileReadResult(FileReadStatus.missing, '');
    }
    final String content = await file.readAsString();
    if (content.trim().isEmpty) {
      return FileReadResult(FileReadStatus.empty, content);
    }
    return FileReadResult(FileReadStatus.success, content);
  }

  @override
  Future<void> write(String content) async {
    final File file = await _file();
    await file.writeAsString(content, flush: true);
  }
}
