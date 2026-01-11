import 'package:flutter/material.dart';
import 'menu.dart';

void main() {
  runApp(const Baslangic());
}

class Baslangic extends StatelessWidget {
  const Baslangic({super.key});

  @override
  Widget build(BuildContext context) {
    return MyApp();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // @override
  // State<MyApp> createState() => MyAppState();
//}

//class MyAppState extends State<MyApp> {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '101 Taş Hesapla',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: Menu(),
    );
  }
}
