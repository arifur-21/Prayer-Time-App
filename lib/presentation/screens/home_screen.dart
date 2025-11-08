import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prayer_time_app/presentation/bloc/post_bloc/PostBloc.dart';
import 'package:prayer_time_app/presentation/bloc/post_bloc/PostEvent.dart';
import 'package:prayer_time_app/presentation/bloc/post_bloc/PostState.dart';
import '../../main.dart';
import '../bloc/prayer_time_state.dart';

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  final ScrollController _scrollController = ScrollController();
  late PostBloc _postBloc;

  @override
  void initState() {
    super.initState();
    _postBloc = sl<PostBloc>();
    _postBloc.add(LoadPostEvent());
    _scrollController.addListener(_onScroll);
  }


  void _onScroll() {
    if (_isBottom && _postBloc.state.hasMore) {
      _postBloc.add(LoadMorePostEvent());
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
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _postBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _postBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text("Paginated Posts")),
        body: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            final postData = state.postData;

            switch (postData.status) {
              case Status.loading:
                return const Center(child: CircularProgressIndicator());

              case Status.error:
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Error: ${postData.message ?? 'Something went wrong'}"),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => _postBloc.add(LoadPostEvent()),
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
                  onRefresh: () async {
                    _postBloc.add(LoadPostEvent());
                  },
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: _postBloc.paginationHelper.hasMore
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
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(child: Text("${post.id}")),
                          title: Text(
                            post.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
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
          },
        ),
      ),
    );
  }
}
