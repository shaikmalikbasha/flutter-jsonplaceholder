// import 'package:dio/dio.dart';
// import 'package:jsonplaceholder/features/posts/data/models/post_model.dart';

// abstract class PostsRemoteDatasource {
//   Future<List<PostModel>> fetchPosts();
// }

// class PostsRemoteDatasourceImpl implements PostsRemoteDatasource {
//   final Dio dioClient;

//   const PostsRemoteDatasourceImpl(this.dioClient);

//   @override
//   Future<List<PostModel>> fetchPosts() async {
//     final response = await dioClient.get<dynamic>('/posts');
//     final data = response.data;

//     if (data is! List<dynamic>) {
//       throw DioException(
//         requestOptions: response.requestOptions,
//         message: 'Expected a List from /posts, got ${data.runtimeType}',
//       );
//     }

//     return [
//       for (final item in data)
//         if (item is Map) PostModel.fromJson(Map<String, dynamic>.from(item)),
//     ];
//   }
// }

// import 'package:dio/dio.dart';
// import 'package:jsonplaceholder/features/posts/data/models/post_model.dart';

// abstract interface class PostsRemoteDatasource {
//   Future<List<PostModel>> fetchPosts({CancelToken? cancelToken});
// }

// final class PostsRemoteDatasourceImpl implements PostsRemoteDatasource {
//   final Dio _dio;

//   const PostsRemoteDatasourceImpl(this._dio);

//   @override
//   Future<List<PostModel>> fetchPosts({CancelToken? cancelToken}) async {
//     final response = await _dio.get<dynamic>(
//       '/posts',
//       cancelToken: cancelToken,
//     );
//     final data = response.data;

//     if (data is! List<dynamic>) {
//       throw DioException(
//         requestOptions: response.requestOptions,
//         type: DioExceptionType.badResponse,
//         message: 'Expected a List from /posts, got ${data.runtimeType}',
//       );
//     }

//     return [
//       for (final item in data)
//         if (item is Map<String, dynamic>)
//           PostModel.fromJson(item)
//         else if (item is Map)
//           PostModel.fromJson(Map<String, dynamic>.from(item))
//         else
//           throw DioException(
//             requestOptions: response.requestOptions,
//             type: DioExceptionType.badResponse,
//             message:
//                 'Expected Map item in /posts list, got ${item.runtimeType}',
//           ),
//     ];
//   }
// }

import 'package:dio/dio.dart';
import 'package:jsonplaceholder/core/network/dio_provider.dart';
import 'package:jsonplaceholder/features/posts/data/models/post_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

abstract class PostsRemoteDatasource {
  Future<List<PostModel>> fetchPosts({CancelToken? cancelToken});
}

class PostsRemoteDatasourceImpl implements PostsRemoteDatasource {
  final Dio _dio;

  const PostsRemoteDatasourceImpl(this._dio);

  @override
  Future<List<PostModel>> fetchPosts({CancelToken? cancelToken}) async {
    final response = await _dio.get<List<dynamic>>(
      '/posts',
      cancelToken: cancelToken,
    );

    final list = response.data ?? const [];
    return list
        .map((item) => PostModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

@riverpod
PostsRemoteDatasource postsRemoteDatasource(Ref ref) {
  return PostsRemoteDatasourceImpl(ref.watch(dioProvider));
}
