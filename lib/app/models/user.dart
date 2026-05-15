// ignore_for_file: overridden_fields

import 'package:hive/hive.dart';

part 'user.g.dart';


abstract interface class AbstractUserModel {
  String get name;
  String? get avatar;
}

@HiveType(typeId: 0)
class UserDataModel extends AbstractUserModel with HiveObjectMixin {

  @HiveField(0)
  @override
  String name;

  @HiveField(1)
  @override
  String? avatar;

  UserDataModel({
    required this.name,
    this.avatar,
  });

  @override
  String toString() {
    return 'UserDataModel(name=$name, avatar=$avatar)';
  }
}
