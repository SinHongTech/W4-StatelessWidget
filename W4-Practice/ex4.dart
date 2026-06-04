import 'package:flutter/material.dart';

enum Location {
  phnompenh(
    label: "PhnomPenh",
    min: "10.0°C",
    max: "30.0°C",
    currentTemp: "12.2°C",
    gradientColor: LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
    ovalColor: Colors.purple,
    imagePath: "assets/ex4/cloudy.png",
  ),
  paris(
    label: "Paris",
    min: "10.0°C",
    max: "40.0°C",
    currentTemp: "22.2°C",
    gradientColor: LinearGradient(colors: [Colors.cyanAccent, Colors.cyan]),
    ovalColor: Colors.cyanAccent,
    imagePath: "assets/ex4/sunnyCloudy.png",
  ),
  rome(
    label: "Rome",
    min: "10.0°C",
    max: "40.0°C",
    currentTemp: "32.2°C",
    gradientColor: LinearGradient(colors: [Colors.pinkAccent, Colors.pink]),
    ovalColor: Colors.pinkAccent,
    imagePath: "assets/ex4/sunny.png",
  ),
  toulouse(
    label: "Toulouse",
    min: "10.0°C",
    max: "40.0°C",
    currentTemp: "42.2°C",
    gradientColor: LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
    ovalColor: Colors.orange,
    imagePath: "assets/ex4/veryCloudy.png",
  ),
  hanoi(
    label: "HaNoi",
    min: "10.0°C",
    max: "40.0°C",
    currentTemp: "33.3°C",
    gradientColor: LinearGradient(
      colors: [
        Color.fromARGB(162, 255, 255, 0),
        Color.fromARGB(255, 222, 202, 25),
      ],
    ),
    ovalColor: Colors.yellowAccent,
    imagePath: "assets/ex4/sunnyCloudy.png",
  );

  final String label;
  final String min;
  final String max;
  final String currentTemp;
  final LinearGradient gradientColor;
  final Color ovalColor;
  final String imagePath;

  const Location({
    required this.label,
    required this.min,
    required this.max,
    required this.currentTemp,
    required this.gradientColor,
    required this.ovalColor,
    required this.imagePath,
  });
}

class WeatherCard extends StatelessWidget {
  final Location location;
  const WeatherCard({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return PhysicalModel(
      color: Colors.white,
      elevation: 8,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: location.gradientColor,
        ),
        child: Stack(
          children: [
            Positioned(
              right: -13,
              top: -10,
              bottom: -10,
              child: Container(
                width: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(100),
                  color: location.ovalColor.withValues(alpha: 0.4),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage(location.imagePath),
                      ),
                      SizedBox(width: 12),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            location.label,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Min ${location.min}",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            "Max ${location.max}",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    location.currentTemp,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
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

class WidgetApp extends StatelessWidget {
  const WidgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue.shade300,
          leading: Icon(Icons.cloud, color: Colors.white),
          title: Text(
            "Weather App",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(Icons.menu, color: Colors.white),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              WeatherCard(location: Location.phnompenh),
              SizedBox(height: 20),
              WeatherCard(location: Location.paris),
              SizedBox(height: 20),
              WeatherCard(location: Location.rome),
              SizedBox(height: 20),
              WeatherCard(location: Location.toulouse),
              SizedBox(height: 20),
              WeatherCard(location: Location.hanoi),
              SizedBox(height: 20),
              WeatherCard(location: Location.phnompenh),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(const WidgetApp());
}
