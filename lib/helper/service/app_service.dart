import 'package:hive/hive.dart';

class AppService {
  Future<Box<T>> openBox<T>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<T>(boxName); // لو مفتوح، هاته ورجعه علطول
    } else {
      return await Hive.openBox<T>(boxName); // لو مقفول، افتحه ورجعه
    }
  }
}
