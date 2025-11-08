
import 'package:equatable/equatable.dart';

abstract class PrayerTimeEvent extends Equatable{

  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class CityChangeEvent extends PrayerTimeEvent{
  final String city;
  CityChangeEvent({ required this.city});
  @override

  List<Object?> get props => [city];
}
class FetchedPrayerTime extends PrayerTimeEvent{
  final DateTime? date;

  FetchedPrayerTime({this.date});

  @override
  List<Object?> get props => [date];
}