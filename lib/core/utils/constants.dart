class Constants {
  static const baseUrl = 'https://api.openweathermap.org';

  /// Pass via `--dart-define=OPENWEATHER_API_KEY=your_key_here`.
  static const apiKeys1 = String.fromEnvironment('OPENWEATHER_API_KEY');
}
