import 'package:prayer_time_app/data/models/PrayerTimeModel.dart';
import 'package:prayer_time_app/domain/repository/prayer_time_repository.dart';

class GetPrayerTimeUseCase{

  final PrayerTimeRepository repository;

  GetPrayerTimeUseCase({required this.repository});
  Future<PrayerTimeModel> getPrayerData(DateTime dateTime, String city, String state, String country) async{
    print("test use case");
    try{
      final response = await repository.getPrayerTime(dateTime, city, state, country);
      print("response usecase $response");
      return response;
    }catch(e){
    print("use case $e");

      rethrow;
    }

  }
}

