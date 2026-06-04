import 'package:flutter/material.dart';

enum ButtonType {
  primary(Colors.blue),
  secondary(Colors.green),
  disabled(Colors.grey);

  final Color color;
  const ButtonType(this.color);
}

enum Position { left, right }

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Position iconposition;
  final ButtonType button;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconposition = Position.left,
    this.button = ButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: button.color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          switch (iconposition) {
            Position.left => Row(
              children: [
                Icon(icon, color: Colors.black54),
                SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(color: Colors.black54, fontSize: 18),
                ),
              ],
            ),
            Position.right => Row(
              children: [
                Text(
                  label,
                  style: TextStyle(color: Colors.black54, fontSize: 18),
                ),
                SizedBox(width: 12),
                Icon(icon, color: Colors.black54),
              ],
            ),
          },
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
        appBar: AppBar(title: Text("Custom buttons")),
        body: Padding(
          padding: EdgeInsetsGeometry.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomButton(label: "Submit", icon: Icons.check),
              SizedBox(height: 20),
              CustomButton(
                label: "Time",
                icon: Icons.access_time,
                iconposition: Position.right,
                button: ButtonType.secondary,
              ),
              SizedBox(height: 20),
              CustomButton(
                label: "Account",
                icon: Icons.account_tree,
                iconposition: Position.right,
                button: ButtonType.disabled,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
