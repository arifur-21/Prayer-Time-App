import 'package:dio/dio.dart';
import 'package:prayer_time_app/data/network/base_api_service.dart';

import '../../core/exceptions/response_api.dart';

class RemoteDataSource extends BaseApiService{

  final Dio dio;

  RemoteDataSource(this.dio);

  @override
  Future getApi(String url) async{
    try{
      final response = await dio
          .get(url).timeout(Duration(seconds: 50));
      print("dat source ${response.statusCode}");
      return ResponseApiCheck.returnResponse(response);
    }catch(e){
      print("error---$e");
      throw ResponseApiCheck.handleException(e);
    }

  }


  }

