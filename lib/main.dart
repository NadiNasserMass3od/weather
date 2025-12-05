import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather/cubit/get_weather/get_cubit.dart';
import 'package:weather/screens/enter_api_key_screen.dart';
import 'package:weather/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String? apiKey = prefs.getString('api_key');
  final bool isLoggedIn = apiKey != null && apiKey.isNotEmpty;
  runApp(
    WeatherApp(
      startScreen: isLoggedIn ? const HomeScreen() : const EnterApiKeyScreen(),
    ),
  );
}

class WeatherApp extends StatelessWidget {
  final Widget startScreen;
  const WeatherApp({super.key, required this.startScreen});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          // textTheme: Theme.of(context).textTheme.apply(bodyColor: white),
        ),
        home: startScreen,
      ),
    );
  }
}
