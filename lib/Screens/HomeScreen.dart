import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/State_Provider.dart';
import '../Card/ListCard.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<ProductProvider>(context, listen: false).fetchProducts());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: Builder(
        builder: (_) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (provider.error.isNotEmpty) {
            return Center(child: Text("Error: ${provider.error}"));
          }
          return RefreshIndicator(
            onRefresh: provider.fetchProducts,
            child: ListView.builder(
              itemCount: provider.products.length,
              itemBuilder: (context, index) {
                final product = provider.products[index];
                return ListCard(
                  data: product,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(data: product),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}