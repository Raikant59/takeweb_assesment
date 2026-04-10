import 'package:flutter/material.dart';
import '../model/Api_model.dart';

class ListCard extends StatelessWidget {
  final Data data;
  final VoidCallback onTap;

  const ListCard({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: ListTile(
        leading: Image.network(data.Image, width: 50),
        title: Text(data.title),
        subtitle: Text("₹${data.price}"),
        onTap: onTap,
      ),
    );
  }
}