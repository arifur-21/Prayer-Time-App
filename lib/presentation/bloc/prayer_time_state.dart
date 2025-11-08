import 'package:equatable/equatable.dart';
import 'package:prayer_time_app/data/models/PrayerTimeModel.dart';

import '../../core/response_status/api_response.dart';

enum Status { initial, loading, success, error}

class PrayerTimeState extends Equatable {

  final String city;
  final ApiResponse<PrayerTimeModel> prayerData;

  const PrayerTimeState({
      this.city = 'Dhaka',
    required this.prayerData
  });

  PrayerTimeState copyWith({
    String? city,
    ApiResponse<PrayerTimeModel>? prayerData
  }) {
    return PrayerTimeState(
      city: city ?? this.city,
        prayerData: prayerData ?? this.prayerData);
  }

  @override

  List<Object?> get props => [city, prayerData];

}
