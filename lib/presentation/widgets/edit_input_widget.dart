import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_bloc.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_event.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_state.dart';


class EditInputWidget extends StatelessWidget {


  const EditInputWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return  BlocBuilder<PrayerTimeBloc, PrayerTimeState>(
      buildWhen: (current,previous)=> current.city != previous.city,
        builder: (context, state){
      return TextFormField(
        keyboardType: TextInputType.text,

        decoration: const InputDecoration(
            hintText: 'City',
            border: OutlineInputBorder()
        ),
        onChanged: (value){
          context.read<PrayerTimeBloc>().add(CityChangeEvent(city: value));
        },
        validator: (value){
          if(value!.isEmpty){
            return 'Enter your city';
          }
          return null;
        },
        onFieldSubmitted: (value){

        },
      );
    });
  }
}
