import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weather/colors/colors.dart';
import 'package:weather/screens/home_screen.dart';

class EnterApiKeyScreen extends StatefulWidget {
  const EnterApiKeyScreen({super.key});
  @override
  State<EnterApiKeyScreen> createState() => _EnterApiKeyScreenState();
}

class _EnterApiKeyScreenState extends State<EnterApiKeyScreen> {
  final TextEditingController _apiKeyController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  Future<void> _saveApiKeyAndNavigate() async {
    if (_formKey.currentState!.validate()) {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('api_key', _apiKeyController.text.trim());
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  Future<void> _launchGitHubReadMe() async {
    final Uri url = Uri.parse('https://github.com/NadiNasserMass3od/weather');

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: blueGrey,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.vpn_key,
                size: 80,
                color: white,
              ),
              const SizedBox(height: 30),
              Text(
                "Enter WeatherAPI Key",
                style: TextStyle(
                  color: white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _apiKeyController,
                style: TextStyle(color: blueGrey),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: white,
                  hintText: "Paste your API Key here",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.lock, color: blueGrey),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the API Key';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveApiKeyAndNavigate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Save & Login",
                    style: TextStyle(
                      color: white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: _launchGitHubReadMe,
                icon: Icon(Icons.info_outline, color: white),
                label: Text(
                  "How to get API Key?",
                  style: TextStyle(
                      color: white, decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
