import 'package:prayer_time_app/domain/entity/Post.dart';
import '../../../core/response_status/api_response.dart';


class PostState {
  final ApiResponse<List<Post>> postData;
  final bool hasMore;
  final String? error;

  PostState({
    required this.postData ,
    this.hasMore = true,
    this.error,
  });

  PostState copyWith({
    final ApiResponse<List<Post>>? postData,
    bool? hasMore,
    String? error,
  }) {
    return PostState(
      postData: postData ?? this.postData,
      hasMore: hasMore ?? this.hasMore,
      error: error ?? this.error,
    );
  }
}
