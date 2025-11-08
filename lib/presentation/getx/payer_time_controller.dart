import 'package:get/get.dart';
import 'package:prayer_time_app/core/response_status/api_response.dart';
import 'package:prayer_time_app/data/models/PrayerTimeModel.dart';
import 'package:prayer_time_app/domain/use_case/get_prayer_time_use_case/get_prayer_time_use_case.dart';

class PrayerTimeController extends GetxController {
  final GetPrayerTimeUseCase prayerTimeUseCase;

  PrayerTimeController({required this.prayerTimeUseCase});

  var prayerData = ApiResponse<PrayerTimeModel>.loading().obs;
  var city = 'Dhaka'.obs;

  Future<void> fetchPrayerTime(DateTime date) async {
    prayerData.value = ApiResponse.loading();

    try {
      final response = await prayerTimeUseCase.getPrayerData(
        date,
        'Dhaka',
        'Dhaka',
        'Bangladesh',
      );
      prayerData.value = ApiResponse.successful(response);
    } catch (e) {
      prayerData.value = ApiResponse.error(e.toString());
    }
  }

  void changeCity(String newCity) {
    city.value = newCity;
  }
}
