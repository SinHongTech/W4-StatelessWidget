import 'package:flutter/material.dart';

enum Product {
  dart(
    title: "Dart",
    description: "the best object language",
    image: "assets/ex3/dart.png",
  ),
  flutter(
    title: "Flutter",
    description: "the best mobile widget library",
    image: "assets/ex3/flutter.png",
  ),
  firebase(
    title: "Firebase",
    description: "the best cloud database",
    image: "assets/ex3/firebase.png",
  );

  final String title;
  final String description;
  final String image;
  const Product({
    required this.title,
    required this.description,
    required this.image,
  });
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: Image.asset(product.image, height: 100, width: 100),
            ),
            SizedBox(height: 5),
            Text(
              product.title,
              style: TextStyle(color: Colors.black54, fontSize: 32),
            ),
            SizedBox(height: 5),
            Text(
              product.description,
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Products", style: TextStyle(color: Colors.black54)),
        ),
        backgroundColor: Colors.blue,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProductCard(product: Product.dart),
                SizedBox(height: 10),
                ProductCard(product: Product.flutter),
                SizedBox(height: 10),
                ProductCard(product: Product.firebase),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
