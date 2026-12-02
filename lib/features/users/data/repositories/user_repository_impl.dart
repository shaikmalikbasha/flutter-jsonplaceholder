import 'package:dio/dio.dart';
import 'package:jsonplaceholder/core/error/failure.dart';
import 'package:jsonplaceholder/features/users/data/datasources/user_remote_datasource.dart';
import 'package:jsonplaceholder/features/users/domain/entities/user_entity.dart';
import 'package:jsonplaceholder/features/users/domain/repositories/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_repository_impl.g.dart';

// class UserRepositoryImpl extends UserRepository {
//   final RemoteUsers remoteUsers;
//   UserRepositoryImpl(this.remoteUsers);

//   @override
//   Future<List<UserEntity>> getUsers() {
//     return remoteUsers.fetchUsers();
//   }
// }

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource _remoteDataSource;

  const UserRepositoryImpl(this._remoteDataSource);

  @override
  Future<({Failure? failure, List<UserEntity>? data})> getUsers() async {
    try {
      final users = await _remoteDataSource.fetchUsers();
      return (failure: null, data: users);
    } on DioException catch (e) {
      return (
        failure: Failure(
          message: e.message ?? 'Network error while fetching users',
          statusCode: e.response?.statusCode,
        ),
        data: null,
      );
    } catch (e) {
      String errorMessage = 'Unexpected error: $e';
      print(errorMessage);
      return (failure: Failure(message: errorMessage), data: null);
    }
  }
}

@riverpod
UserRepository userRepository(Ref ref) {
  return UserRepositoryImpl(ref.watch(userRemoteDataSourceProvider));
}
