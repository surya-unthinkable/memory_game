import 'package:hive/hive.dart';
import 'package:memory_game/app/models/user.dart';


abstract class HiveKeys {
  static const appBox = 'app_box';
  static const userBox = 'user_box';
  static const userData = 'user_data';
}

class HiveDB {
  HiveDB._();

  static final HiveDB instance = HiveDB._();

  late Box _userBox;

  Future<void> init() async {
    Hive.registerAdapter(UserDataModelAdapter());
    _userBox = await Hive.openBox(HiveKeys.userBox);
  }

  Future<void> saveUser(UserDataModel user) async {
    await _userBox.put(HiveKeys.userData, user);
  }

  UserDataModel? getUserData() {
    return _userBox.get(HiveKeys.userData);
  }

  Future<void> deleteUserData() async {
    await _userBox.delete(HiveKeys.userData);
  }
}
