import '../entity/Post.dart';

abstract class PrayerTimeRepository{

  Future<dynamic> getPrayerTime(DateTime dateTime, String city, String state, String country);
  Future<List<Post>> getPosts(int page, int limit);
}