import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prayer_time_app/presentation/getx/post/post_controller.dart';
import '../../../core/response_status/api_response.dart';
import '../../../domain/entity/Post.dart';
import '../../bloc/prayer_time_state.dart';

class PostPageGetx extends StatefulWidget {
  const PostPageGetx({super.key});

  @override
  State<PostPageGetx> createState() => _PostPageGetxState();
}

class _PostPageGetxState extends State<PostPageGetx> {
  final ScrollController _scrollController = ScrollController();
  late final PostController _controller;

  @override
  void initState() {
    super.initState();

    _controller = Get.find<PostController>();
    _controller.loadPosts();

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_isBottom && _controller.hasMore.value) {
      _controller.loadMorePosts();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll - 200);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Paginated Posts")),
      body: Obx(() {
        final postData = _controller.postData.value;

        switch (postData.status) {
          case Status.loading:
            return const Center(child: CircularProgressIndicator());

          case Status.error:
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(postData.message ?? "Something went wrong"),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => _controller.loadPosts(),
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );

          case Status.success:
            final posts = postData.data ?? [];
            if (posts.isEmpty) {
              return const Center(child: Text("No posts available"));
            }

            return RefreshIndicator(
              onRefresh: () => _controller.loadPosts(),
              child: ListView.builder(
                controller: _scrollController,
                itemCount: _controller.hasMore.value
                    ? posts.length + 1
                    : posts.length,
                itemBuilder: (context, index) {
                  if (index == posts.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  final post = posts[index];
                  return Card(
                    margin:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: ListTile(
                      leading: CircleAvatar(child: Text("${post.id}")),
                      title: Text(
                        post.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      subtitle: Text(
                        post.body,
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ),
                  );
                },
              ),
            );

          default:
            return const SizedBox();
        }
      }),
    );
  }
}
