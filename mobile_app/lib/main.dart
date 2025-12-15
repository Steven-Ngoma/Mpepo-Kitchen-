import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/product_list_screen_updated.dart';
import 'services/cart_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartManager(),
      child: MaterialApp(
        title: 'Mpepo Kitchen',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          scaffoldBackgroundColor: Colors.grey[50],
        ),
        home: ProductListScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

