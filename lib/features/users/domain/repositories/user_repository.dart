import 'package:jsonplaceholder/core/error/failure.dart';
import 'package:jsonplaceholder/features/users/domain/entities/user_entity.dart';

abstract interface class UserRepository {
  Future<({Failure? failure, List<UserEntity>? data})> getUsers();
  // Future<({Failure? failure, UserEntity? data})> getUserById(int id);
}
