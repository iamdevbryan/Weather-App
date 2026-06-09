class Weather {
  final double temperature;
  final String description;
  final int sunriseTimestamp;
  final double humidity;
  final double windSpeed;
  final int timezoneOffset;
  DateTime? sunrise;

  Weather({
    required this.temperature,
    required this.description,
    required this.sunriseTimestamp,
    required this.humidity,
    required this.windSpeed,
    required this.timezoneOffset,
  }) {
    sunrise = sunriseConvertFormat();
  }

  DateTime sunriseConvertFormat() {
    return DateTime.fromMillisecondsSinceEpoch(
      sunriseTimestamp * 1000,
      isUtc: true,
    );
  }
}
