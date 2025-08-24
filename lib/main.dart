import 'package:flutter/material.dart';
import 'package:mobilelab1cet203/screen/item.dart';
import 'package:mobilelab1cet203/screen/addform.dart';

void main() {
  runApp(const MyApp());      
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Item(),    
        '/addform': (context) => const AddForm(),  
      },
    );
  }
}
