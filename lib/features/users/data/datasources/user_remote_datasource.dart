import 'package:dio/dio.dart';
import 'package:jsonplaceholder/core/network/dio_provider.dart';
import 'package:jsonplaceholder/features/users/data/models/user_modal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_remote_datasource.g.dart';

abstract interface class UserRemoteDataSource {
  Future<List<UserModel>> fetchUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dioClient;

  const UserRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<UserModel>> fetchUsers() async {
    final Response<dynamic> response = await dioClient.get('/users');
    final dynamic data = response.data;

    if (data is! List<dynamic>) {
      throw DioException(
        requestOptions: response.requestOptions,
        message: 'Expected a list from /users, got ${data.runtimeType}',
      );
    }

    final List<UserModel> users = <UserModel>[];
    for (final item in data) {
      if (item is Map) {
        users.add(UserModel.fromJson(Map<String, dynamic>.from(item)));
      }
    }
    return users;
  }
}

@riverpod
UserRemoteDataSource userRemoteDataSource(Ref ref) {
  return UserRemoteDataSourceImpl(ref.watch(dioProvider));
}
