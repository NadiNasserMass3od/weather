# ☁️ Flutter Weather App

A clean and efficient **Weather Forecast Application** built with **Flutter**. This app allows users to check real-time weather conditions and a 3-day forecast for any city. It features a secure login system where users provide their own **WeatherAPI** key, which is stored locally for a seamless experience.

## ✨ Features

- **Secure API Key Entry:** Users input their own API Key once, and it is securely saved using `Shared Preferences`.
- **Real-time Weather:** Displays current temperature, condition, and location details.
- **3-Day Forecast:** Shows forecast cards for today, tomorrow, and the day after.
- **City Search:** Search for weather conditions in any city globally.
- **State Management:** Built using **Bloc/Cubit** for efficient state handling (Loading, Success, Failure).
- **Persistent Login:** The app remembers the API key even after restarting.
- **Logout Functionality:** Ability to remove the saved API Key and return to the entry screen.
- **Dynamic UI:** Clean interface with `BlueGrey` theme and dynamic weather icons.

## 📸 Screenshots

|                      API Entry Screen                       |                        Home Screen                         |                   Search & Forecast                   |
| :---------------------------------------------------------: | :--------------------------------------------------------: | :---------------------------------------------------: |
| <img src="assets/Screenshots/entry_screen.png" width="250"> | <img src="assets/Screenshots/home_screen.png" width="250"> | <img src="assets/Screenshots/search.png" width="250"> |

## 🛠️ Tech Stack

- **Framework:** [Flutter](https://flutter.dev/)
- **Language:** [Dart](https://dart.dev/)
- **State Management:** [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **Networking:** [dio](https://pub.dev/packages/dio)
- **Local Storage:** [shared_preferences](https://pub.dev/packages/shared_preferences)
- **Utilities:** [intl](https://pub.dev/packages/intl) (Date formatting), [url_launcher](https://pub.dev/packages/url_launcher).
- **API Provider:** [WeatherAPI.com](https://www.weatherapi.com/)

## 🔑 Getting an API Key

To use this application, you need a free API key from WeatherAPI.

1. Go to [WeatherAPI.com](https://www.weatherapi.com/).
2. Sign up for a free account.
3. Navigate to your dashboard and copy the **API Key**.
4. Open the app, click on **"How to get API Key?"** or paste the key directly into the input field.
5. Click **"Save & Login"**.

## 📂 Project Structure

```text
lib/
├── colors/
│   └── colors.dart           # App color palette
├── cubit/
│   └── get_weather/          # Cubit & States for weather logic
├── models/
│   ├── weather_model.dart    # Main data model
│   ├── current_model.dart    # Current weather data parsing
│   └── forecast_model.dart   # Forecast data parsing
├── screens/
│   ├── enter_api_key_screen.dart # Login/Entry screen
│   ├── home_screen.dart      # Main dashboard
│   ├── loading_screen.dart   # Loading indicator
│   └── error_screen.dart     # Error display
├── services/
│   ├── weather_api.dart      # Dio API calls
│   └── get_icon_url.dart     # Helper for weather icons
├── widgets/
│   ├── weather_card.dart     # Forecast day card widget
│   ├── weather_info.dart     # Current weather info widget
│   └── search_bar.dart       # Search text field
└── main.dart                 # App entry point & Logic
```
