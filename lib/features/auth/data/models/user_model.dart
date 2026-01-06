import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
  });

  factory UserModel.fromFirebaseUser(String id, String email) {
    return UserModel(id: id, email: email);
  }
}

