import 'package:flutter/cupertino.dart';
import 'package:prayer_time_app/data/models/PrayerTimeModel.dart';
import 'package:prayer_time_app/data/network/base_api_service.dart';
import 'package:prayer_time_app/domain/entity/Post.dart';

import '../../domain/repository/prayer_time_repository.dart';
import '../models/PostModel.dart';

class PrayerTimeRepositoryImpl extends PrayerTimeRepository{

  final BaseApiService baseApiService;
  PrayerTimeRepositoryImpl({required this.baseApiService});

  @override
  Future getPrayerTime(DateTime dateTime, String city, String state, String country) async {
    try{
      final response = await baseApiService.getApi("https://api.aladhan.com/v1/timingsByCity/$dateTime?city=$city&state=$state&country=$country&method=1");
      return PrayerTimeModel.fromJson(response);
    }catch(e){

      rethrow;

    }

  }



  @override
  Future<List<Post>> getPosts(int page, int limit) async {
    final url = "https://jsonplaceholder.typicode.com/posts?_page=$page&_limit=$limit";
    final response = await baseApiService.getApi(url);
    return (response as List).map((e) => PostModel.fromJson(e)).toList();
  }


}