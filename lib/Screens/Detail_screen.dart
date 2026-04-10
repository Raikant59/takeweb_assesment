import 'package:flutter/material.dart';
import '../model/Api_model.dart';

class DetailScreen extends StatelessWidget {
  final Data data;
  const DetailScreen({required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(data.title)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(data.Image),
            SizedBox(height: 20),
            Text(data.title, style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text(data.description),
            SizedBox(height: 10),
            Text("Price: ₹${data.price}",
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}