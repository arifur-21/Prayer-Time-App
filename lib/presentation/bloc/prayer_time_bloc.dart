import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prayer_time_app/core/response_status/api_response.dart';

import 'package:prayer_time_app/domain/use_case/get_prayer_time_use_case/get_prayer_time_use_case.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_event.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_state.dart';

class PrayerTimeBloc extends Bloc<PrayerTimeEvent, PrayerTimeState> {

  GetPrayerTimeUseCase prayerTimeUseCase;


  PrayerTimeBloc({required this.prayerTimeUseCase }): super(PrayerTimeState(prayerData: ApiResponse.loading())) {

    on<CityChangeEvent>(_onCityChange);
    on<FetchedPrayerTime>(_fetchedPrayerData);
  }
  void _fetchedPrayerData(
      FetchedPrayerTime event, Emitter<PrayerTimeState> emit) async {
    emit(state.copyWith(prayerData: ApiResponse.loading()));

    try {

      final date = event.date ?? DateTime.now();
      final value = await prayerTimeUseCase.getPrayerData(
        date,
        "Dhaka",
        "Dhaka",
        "Bangladesh",
      );

      emit(state.copyWith(prayerData: ApiResponse.successful(value)));
    } catch (e) {
      print("bloc error $e");
      emit(state.copyWith(prayerData: ApiResponse.error(e.toString())));
    }
  }

  void _onCityChange(CityChangeEvent event, Emitter<PrayerTimeState> emit) {
    print("city -- ${event.city}");
    emit(state.copyWith(city: event.city));
  }



}



