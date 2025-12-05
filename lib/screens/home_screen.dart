import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather/colors/colors.dart';
import 'package:weather/cubit/get_weather/get_cubit.dart';
import 'package:weather/cubit/get_weather/get_state.dart';
import 'package:weather/screens/enter_api_key_screen.dart';
import 'package:weather/screens/loading_screen.dart';
import 'package:weather/widgets/search_bar.dart';
import 'package:weather/widgets/weather_card.dart';
import 'package:weather/widgets/weather_info.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    BlocProvider.of<WeatherCubit>(context).getWeather();
    super.initState();
  }

  Future<void> _logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('api_key'); // حذف المفتاح

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const EnterApiKeyScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: blueGrey,
      appBar: AppBar(
        backgroundColor: blueGrey,
        foregroundColor: white,
        title: Text(
          "Weather",
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: "Logout / Change API Key",
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          spacing: MediaQuery.of(context).size.height * 0.06,
          children: [
            SearchTite(),
            BlocBuilder<WeatherCubit, WeatherState>(
              builder: (context, state) {
                if (state is SuccesWeather) {
                  return Column(
                    spacing: MediaQuery.of(context).size.height * 0.04,
                    children: [
                      WeatherInfo(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: MediaQuery.of(context).size.width * 0.04,
                        children: [
                          WeatherCard(
                            weatherDay: 0,
                          ),
                          WeatherCard(
                            weatherDay: 1,
                          ),
                          WeatherCard(
                            weatherDay: 2,
                          ),
                        ],
                      ),
                    ],
                  );
                } else if (state is LoadingWeather) {
                  return LoadingScreen();
                } else if (state is FailureWeather) {
                  return Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Failed to load weather data.\nCheck your API Key or City Name.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: white, fontSize: 16),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            BlocProvider.of<WeatherCubit>(context).getWeather();
                          },
                          child: const Text("Retry"),
                        )
                      ],
                    ),
                  );
                } else {
                  return Center(
                    child: Text(
                      "Start searching...",
                      style: TextStyle(color: white),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
