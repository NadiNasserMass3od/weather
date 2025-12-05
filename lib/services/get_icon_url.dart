String? getIcon(String textValues) {
  switch (textValues) {
    case "Clear":
      return 'https://cdn.weatherapi.com/weather/64x64/night/113.png';
    case "Cloudy ":
      return 'https://cdn.weatherapi.com/weather/64x64/day/119.png';
    case "Overcast ":
      return 'https://cdn.weatherapi.com/weather/64x64/night/122.png';
    case "Partly Cloudy ":
      return 'https://cdn.weatherapi.com/weather/64x64/day/116.png';
    case "Sunny":
      return 'https://cdn.weatherapi.com/weather/64x64/day/113.png';
    case "Clear ":
      return 'https://cdn.weatherapi.com/weather/64x64/night/113.png';
    default:
      return null;
  }
}
