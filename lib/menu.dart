import 'package:flutter/material.dart';
import 'okey101Hesaplayici.dart';
import 'okeyTasSayma.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return AnaMenu();
  }
}

class AnaMenu extends StatelessWidget {
  const AnaMenu({super.key});
  // @override
  // State<MyApp> createState() => MyAppState();
//}

//class MyAppState extends State<MyApp> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Uygulamalar"),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/ayarlar');
              },
              icon: const Icon(Icons.menu))
        ],

      ),
      body: Column(
        children: [
          ListTile(
            title: Text("101 okey puan hesapla"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Home()),
              );
            },
          ),
          ListTile(
            title: Text("Taş sayma uygulaması"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyHomePage()),
              );
            },
          )
        ],
      ),
    );
  }
}
