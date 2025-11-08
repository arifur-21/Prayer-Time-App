import '../../domain/entity/Post.dart';

abstract class BaseApiService {
  Future<dynamic> getApi(String url);


}
