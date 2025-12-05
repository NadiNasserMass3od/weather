import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/colors/colors.dart';
import 'package:weather/cubit/get_weather/get_cubit.dart';

class SearchTite extends StatefulWidget {
  const SearchTite({super.key});

  @override
  State<SearchTite> createState() => _SearchTiteState();
}

class _SearchTiteState extends State<SearchTite> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextField(
              controller: searchController,
              onSubmitted: (value) {
                BlocProvider.of<WeatherCubit>(context)
                    .getWeather(loction: searchController.text);
              },
              cursorColor: blueGrey,
              decoration: InputDecoration(
                hint: Text("search here..."),
                border: InputBorder.none,
                suffixIcon: Icon(
                  Icons.search,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
