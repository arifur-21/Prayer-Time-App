import 'package:get/get.dart';
import '../../../core/response_status/api_response.dart';
import '../../../data/network/pagination/pagination_helper.dart';
import '../../../domain/entity/Post.dart';

class PostController extends GetxController {
  final PaginationHelper<Post> paginationHelper;

  // Rx states
  var postData = ApiResponse<List<Post>>.loading().obs;
  var hasMore = true.obs;

  PostController({required this.paginationHelper});

  // Load initial posts
  Future<void> loadPosts() async {
    try {
      postData.value = ApiResponse.loading();
      final posts = await paginationHelper.loadNextPage(reset: true);
      hasMore.value = paginationHelper.hasMore;
      postData.value = ApiResponse.successful(posts);
    } catch (e) {
      postData.value = ApiResponse.error(e.toString());
    }
  }

  // Load more posts for pagination
  Future<void> loadMorePosts() async {
    if (!hasMore.value) return;
    try {
      final posts = await paginationHelper.loadNextPage();
      hasMore.value = paginationHelper.hasMore;
      postData.value = ApiResponse.successful(posts);
    } catch (e) {
      postData.value = ApiResponse.error(e.toString());
    }
  }
}
