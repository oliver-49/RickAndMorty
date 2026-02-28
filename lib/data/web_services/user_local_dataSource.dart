import 'package:hive/hive.dart';

class UserLocalDataSource {
  static const String _userBoxName = 'userBox';

  Future<void> saveName(String name) async {
    var box = await Hive.openBox(_userBoxName);
    await box.put('name', name);
  }

  Future<String?> getName() async {
    var box = await Hive.openBox(_userBoxName);
    return box.get('name');
  }
}
