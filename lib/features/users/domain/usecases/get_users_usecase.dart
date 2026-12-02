import 'package:jsonplaceholder/core/error/failure.dart';
import 'package:jsonplaceholder/features/users/domain/entities/user_entity.dart';
import 'package:jsonplaceholder/features/users/domain/repositories/user_repository.dart';

class GetUsersUseCase {
  final UserRepository _repository;

  const GetUsersUseCase(this._repository);

  Future<({Failure? failure, List<UserEntity>? data})> call() {
    return _repository.getUsers();
  }
}
