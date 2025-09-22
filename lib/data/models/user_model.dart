import 'package:assignment_10/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel(
    super.hasSeenWelcome, {
    required super.uid,
    required super.name,
    required super.email,
  });
}
