import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/response_status/api_response.dart';
import '../../../data/network/pagination/pagination_helper.dart';
import '../../../domain/entity/Post.dart';


import 'PostEvent.dart';
import 'PostState.dart';

class PostBloc extends Bloc<PostEvent, PostState> {

  late PaginationHelper<Post> paginationHelper;

  PostBloc({ required this.paginationHelper}) : super(PostState(postData: ApiResponse.loading())) {

    on<LoadPostEvent>(_onLoadPosts);
    on<LoadMorePostEvent>(_onLoadMorePosts);
  }

  Future<void> _onLoadPosts(
      LoadPostEvent event, Emitter<PostState> emit) async {
    try {
      emit(state.copyWith(postData: ApiResponse.loading()));
      final posts = await paginationHelper.loadNextPage(reset: true);
      emit(state.copyWith(postData: ApiResponse.successful(posts), hasMore: paginationHelper.hasMore));
    } catch (e) {
      emit(state.copyWith(postData: ApiResponse.error(e.toString())));
    }
  }

  Future<void> _onLoadMorePosts(
      LoadMorePostEvent event, Emitter<PostState> emit) async {
    try {
      if (!paginationHelper.hasMore) return;
      final posts = await paginationHelper.loadNextPage();
      emit(state.copyWith(postData: ApiResponse.successful(posts),hasMore: paginationHelper.hasMore));
    } catch (e) {
      emit(state.copyWith(postData: ApiResponse.error(e.toString())));
    }
  }
}
