import "package:flutter/material.dart";
import 'dart:math' show pi;
import './weather.dart' show Weather;
import './time.dart' as Time;

void main() {
  runApp(MyApp());
}

Weather weather = Weather(
  temperature: 22,
  description: "Sky is clear",
  sunriseTimestamp: 1777437375,
  humidity: 58,
  windSpeed: 8.23,
  timezoneOffset: 3600,
);

final DateTime time = Time.displayTime(weather.timezoneOffset);

Widget infosTown({
  required String imagePath,
  required String infoTtile,
  required String infoData,
}) {
  return Column(
    children: <Widget>[
      SizedBox(height: 30, width: 30, child: Image.asset(imagePath)),
      DefaultTextStyle(
        style: const TextStyle(
          color: Color(0xFF151A20),
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
        child: Text(infoTtile),
      ),
      DefaultTextStyle(
        style: const TextStyle(
          color: Color(0xFF151A20),
          fontSize: 23,
          fontWeight: FontWeight.w400,
        ),
        child: Text(infoData),
      ),
    ],
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: WeatherPage());
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      color: const Color(0xFFE5ECF4),

      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Center(
              child: Column(
                spacing: 10,
                children: [
                  DefaultTextStyle(
                    style: const TextStyle(
                      color: Color(0xFF00020B),
                      fontSize: 30,
                    ),
                    child: Text("Abidjan"),
                  ),
                  DefaultTextStyle(
                    style: const TextStyle(
                      color: Color(0xFF00020B),
                      fontSize: 15,
                    ),
                    child: Text(
                      "${Time.days[time.weekday - 1]} : ${time.hour > 12 ? time.hour - 12 : time.hour}:${time.minute} ${time.hour > 12 ? "PM" : "AM"}",
                    ),
                  ),
                ],
              ),
            ),
            Center(child: Image.asset("assets/sun_cloud_angled_rain.png")),
            Center(
              child: Column(
                children: [
                  DefaultTextStyle(
                    style: const TextStyle(
                      color: Color(0xFF151A20),
                      fontSize: 40,
                      fontWeight: FontWeight.w400,
                    ),
                    child: Text("${weather.temperature.toInt()}°"),
                  ),
                  DefaultTextStyle(
                    style: const TextStyle(
                      color: Color(0xFF151A20),
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      height: 1.5,
                    ),
                    child: Text(
                      weather.description,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),

            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                infosTown(
                  imagePath: "assets/sunrise.png",
                  infoTtile: "SUNRISE",
                  infoData:
                      "${weather.sunrise?.hour}:${weather.sunrise?.minute}",
                ),
                SizedBox(
                  height: 30,
                  child: VerticalDivider(
                    color: Color.fromARGB(144, 21, 26, 32),
                    thickness: 1,
                    width: 20,
                  ),
                ),
                infosTown(
                  imagePath: "assets/humidity.png",
                  infoTtile: "HUMIDITY",
                  infoData: "${weather.humidity.toInt()}%",
                ),
                SizedBox(
                  height: 30,
                  child: VerticalDivider(
                    color: Color.fromARGB(144, 21, 26, 32),
                    thickness: 1,
                    width: 20,
                  ),
                ),
                infosTown(
                  imagePath: "assets/wind.png",
                  infoTtile: "WIND",
                  infoData: "${weather.windSpeed}m/s",
                ),
              ],
            ),
            AnimatedPositioned(
              duration: Duration(seconds: 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  DefaultTextStyle(
                    style: const TextStyle(
                      color: Color.fromARGB(106, 21, 26, 32),
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                      height: 1.5,
                    ),
                    child: Text("Swip to see options"),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Transform.rotate(
                        angle: -pi / 2.0,
                        child: Icon(
                          Icons.chevron_right_rounded,
                          color: Color.fromARGB(50, 21, 26, 32),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
