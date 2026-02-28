import 'package:rick_morty_app/data/web_services/user_local_dataSource.dart';

class UserRepository {
  final UserLocalDataSource localDataSource;

  UserRepository(this.localDataSource);

  Future<void> cacheUserName(String name) async {
    await localDataSource.saveName(name);
  }

  Future<String> getUserName() async {
    final name = await localDataSource.getName();
    return name ?? "";
  }
}
