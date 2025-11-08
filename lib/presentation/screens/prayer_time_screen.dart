import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_bloc.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_state.dart';
import '../bloc/prayer_time_event.dart';
import '../../main.dart';

class PrayerTimeScreen extends StatefulWidget {
  const PrayerTimeScreen({super.key});

  @override
  State<PrayerTimeScreen> createState() => _PrayerTimeScreenState();
}

class _PrayerTimeScreenState extends State<PrayerTimeScreen> {
  late final PrayerTimeBloc _prayerTimeBloc;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    _prayerTimeBloc = sl<PrayerTimeBloc>();
    _prayerTimeBloc.add(FetchedPrayerTime(date: _selectedDate));
  }

  @override
  void dispose() {

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Prayer Time App",
          style: TextStyle(fontSize: 25, color: Colors.white),
        ),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month, size: 40, color: Colors.white),
            onPressed: () => _selectDate(context),
          )
        ],
      ),
      body: BlocProvider.value(
        value: _prayerTimeBloc,
        child: BlocBuilder<PrayerTimeBloc, PrayerTimeState>(
          builder: (context, state) {
            final prayerData = state.prayerData;

            switch (prayerData.status) {
              case Status.loading:
                return const Center(child: CircularProgressIndicator());

              case Status.error:
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(prayerData.message ?? "Something went wrong"),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => _prayerTimeBloc.add(FetchedPrayerTime(date: _selectedDate)),
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                );

              case Status.success:
                if (prayerData.data == null) {
                  return const Center(child: Text("No data found"));
                }

                final timings = prayerData.data!.data.timings;

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 6,
                        color: Colors.blue,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            children: [
                              const Text(
                                "Selected Date",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "${_selectedDate.day}-${_selectedDate.month}-${_selectedDate.year}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildPrayerCard("Fajr", timings.fajr),
                      _buildPrayerCard("Sunrise", timings.sunrise),
                      _buildPrayerCard("Dhuhr", timings.dhuhr),
                      _buildPrayerCard("Asr", timings.asr),
                      _buildPrayerCard("Maghrib", timings.maghrib),
                      _buildPrayerCard("Isha", timings.isha),
                    ],
                  ),
                );

              default:
                return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.teal,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _prayerTimeBloc.add(FetchedPrayerTime(date: _selectedDate));
    }
  }
}

Widget _buildPrayerCard(String name, String time) {
  return Card(
    elevation: 4,
    margin: const EdgeInsets.symmetric(vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: ListTile(
      leading: const Icon(Icons.access_time, color: Colors.teal),
      title: Text(
        name,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      trailing: Text(
        time,
        style: const TextStyle(fontSize: 18, color: Colors.black87),
      ),
    ),
  );
}
