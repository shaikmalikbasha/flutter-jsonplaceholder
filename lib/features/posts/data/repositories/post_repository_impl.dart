import 'package:dio/dio.dart';
import 'package:jsonplaceholder/core/error/failure.dart';
import 'package:jsonplaceholder/features/posts/data/datasources/posts_remote_datasource.dart';
import 'package:jsonplaceholder/features/posts/data/models/post_model.dart';
import 'package:jsonplaceholder/features/posts/domain/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostsRemoteDatasource postsRemoteDatasource;

  const PostRepositoryImpl(this.postsRemoteDatasource);

  @override
  Future<({Failure? failure, List<PostModel>? posts})> getPosts() async {
    try {
      final posts = await postsRemoteDatasource.fetchPosts();
      return (failure: null, posts: posts);
    } on DioException catch (e) {
      String errorMessage = 'Unexpected error: $e';
      print(errorMessage);
      return (
        failure: Failure(
          message: errorMessage,
          statusCode: e.response?.statusCode,
        ),
        posts: null,
      );
    } catch (e) {
      String errorMessage = 'Unexpected error: $e';
      print(errorMessage);
      return (failure: Failure(message: errorMessage), posts: null);
    }
  }
}
