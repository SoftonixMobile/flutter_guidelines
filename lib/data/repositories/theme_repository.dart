import 'package:injectable/injectable.dart';
import 'package:persistent_storage/persistent_storage.dart';
import 'package:storage/storage.dart';

@LazySingleton(scope: 'app')
class ThemeRepository(final PersistentStorage _storage) {
  static const themeModeKey = 'theme_mode';

  Future<String?> getThemeMode() async {
    try {
      return await _storage.read(key: themeModeKey);
    } on StorageException {
      return null;
    }
  }

  Future<void> saveThemeMode(String mode) {
    return _storage.write(key: themeModeKey, value: mode);
  }
}
