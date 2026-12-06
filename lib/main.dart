import 'package:flutter/material.dart';
import 'package:tasks/models/product.dart';
import 'package:tasks/ui/product_detailed_screen/product_detailed_screen.dart';
import 'package:tasks/ui/products_screen/products_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
    home: ProductsScreen(),
     routes:{ ProductDetailedScreen.routeName:(context) => ProductDetailedScreen(),}
);
  }}