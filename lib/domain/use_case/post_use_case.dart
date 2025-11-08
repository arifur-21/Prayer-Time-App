// domain/use_case/get_posts_use_case.dart


import 'package:prayer_time_app/domain/repository/prayer_time_repository.dart';

import '../entity/Post.dart';

class GetPostsUseCase {
  final PrayerTimeRepository repository;

  GetPostsUseCase({required this.repository});


  Future<List<Post>> execute(int page, int limit) async {
    return await repository.getPosts(page, limit);
  }
}
