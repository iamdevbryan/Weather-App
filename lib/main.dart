import "package:flutter/material.dart";

void main() => runApp(MyApp());

Widget infosTown({
  required String imagePath,
  required String infoTtile,
  required String infoData,
}) {
  return Column(
    children: <Widget>[
      Container(child: Image.asset(imagePath), height: 30, width: 30),
      DefaultTextStyle(
        style: const TextStyle(
          color: Color(0xFF151A20),
          fontSize: 20,
          fontWeight: FontWeight.w300,
        ),
        child: Text(infoTtile),
      ),
      DefaultTextStyle(
        style: const TextStyle(
          color: Color(0xFF151A20),
          fontSize: 20,
          fontWeight: FontWeight.w300,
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
          children: [
            IconButton(
              onPressed: () => print("pressed"),
              icon: Icon(Icons.menu),
            ),
            Center(
              child: DefaultTextStyle(
                style: const TextStyle(color: Color(0xFF00020B), fontSize: 30),
                child: Text("Karachi"),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(top: 10),
                child: DefaultTextStyle(
                  style: const TextStyle(
                    color: Color(0xFF00020B),
                    fontSize: 15,
                  ),
                  child: Text("MONDAY : 7:00 AM"),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 40),
              child: Center(
                child: Image.asset("assets/sun_cloud_angled_rain.png"),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(top: 30),
                child: DefaultTextStyle(
                  style: const TextStyle(
                    color: Color(0xFF151A20),
                    fontSize: 40,
                    fontWeight: FontWeight.w300,
                  ),
                  child: Text("22°C"),
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(top: 5),
                child: DefaultTextStyle(
                  style: const TextStyle(
                    color: Color(0xFF151A20),
                    fontSize: 20,
                    fontWeight: FontWeight.w300,
                    height: 1.5,
                  ),
                  child: Text(
                    "Good morning \nWassim",
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  infosTown(
                    imagePath: "assets/sunrise.png",
                    infoTtile: "SUNRISE",
                    infoData: "7:00",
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
