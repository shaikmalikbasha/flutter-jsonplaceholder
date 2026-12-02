import 'package:jsonplaceholder/features/users/data/repositories/user_repository_impl.dart';
import 'package:jsonplaceholder/features/users/domain/entities/user_entity.dart';
import 'package:jsonplaceholder/features/users/domain/usecases/get_users_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'users_providers.g.dart';

@riverpod
GetUsersUseCase getUsersUseCase(Ref ref) {
  return GetUsersUseCase(ref.watch(userRepositoryProvider));
}

// @riverpod
// GetUserByIdUseCase getUserByIdUseCase(Ref ref) {
//   return GetUserByIdUseCase(ref.watch(userRepositoryProvider));
// }

@riverpod
class UsersNotifier extends _$UsersNotifier {
  @override
  Future<List<UserEntity>> build() async {
    return _loadUsers();
  }

  Future<List<UserEntity>> _loadUsers() async {
    final useCase = ref.read(getUsersUseCaseProvider);
    final result = await useCase();
    if (result.failure != null) {
      throw Exception(result.failure!.message);
    }
    return result.data ?? const [];
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_loadUsers);
  }
}

// @riverpod
// Future<User> userById(Ref ref, int id) async {
//   final useCase = ref.watch(getUserByIdUseCaseProvider);
//   final result = await useCase(id);
//   if (result.failure != null || result.data == null) {
//     throw Exception(result.failure?.message ?? 'User not found');
//   }
//   return result.data!;
// }
