import 'package:flutter/material.dart';

class HobbyCard extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  const HobbyCard({super.key, required this.text, required this.icon, this.color = Colors.blue});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 32),
          const SizedBox(width: 20),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 18)),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[400],
        appBar: AppBar(title: const Text("My Hobbies")),
        body: Padding(
          padding: EdgeInsets.all(40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HobbyCard(text: "Football",icon: Icons.sports_soccer,),
              SizedBox(height: 10),
              HobbyCard(text: "Cooking",icon: Icons.soup_kitchen,color: Colors.green[600]!,),
              SizedBox(height: 10),
              HobbyCard(text: "Hang out",icon: Icons.groups,color: Colors.yellow[600]!,),
            ],
          ),
        ),
      ),
    ),
  );
}
