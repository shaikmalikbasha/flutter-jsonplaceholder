import 'package:jsonplaceholder/core/error/failure.dart';
import 'package:jsonplaceholder/features/posts/data/models/post_model.dart';

abstract interface class PostRepository {
  Future<({Failure? failure, List<PostModel>? posts})> getPosts();
}
