import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  // @override
 // State<MyHomePage> createState() => _MyHomePageState();
//}

//class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return OkeyTaslari();
  }
}


class OkeyTaslari extends StatefulWidget {
  const OkeyTaslari({super.key});

  @override
  State<OkeyTaslari> createState() => _OkeyTaslariState();
}

class _OkeyTaslariState extends State<OkeyTaslari> {
  static const int satirSayisi = 8;
  static const int tasSayisi = 13;

  final List<Color> renkler = [
    Colors.red,
    Colors.red,
    Colors.amber,
    Colors.amber,
    Colors.blue,
    Colors.blue,
    Colors.black,
    Colors.black,
  ];

  late List<bool> seciliTaslar;

  @override
  void initState() {
    super.initState();
    seciliTaslar = List.generate(satirSayisi * tasSayisi, (_) => false);
  }

  void tasToggle(int index) {
    setState(() {
      seciliTaslar[index] = !seciliTaslar[index];
    });
  }

  void resetTaslar() {
    setState(() {
      seciliTaslar = List.generate(satirSayisi * tasSayisi, (_) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Okey Taş Sayma")),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: List.generate(satirSayisi, (satirIndex) {
                return TasSatiri(
                  renk: renkler[satirIndex],
                  satirIndex: satirIndex,
                  tasSayisi: tasSayisi,
                  seciliTaslar: seciliTaslar,
                  onTap: tasToggle,
                );
              }),
            ),
          ),
          ElevatedButton(
            onPressed: resetTaslar,
            child: const Text("Sıfırla"),
          ),
        ],
      ),
    );
  }
}
class TasSatiri extends StatelessWidget {
  final Color renk;
  final int satirIndex;
  final int tasSayisi;
  final List<bool> seciliTaslar;
  final Function(int) onTap;

  const TasSatiri({
    super.key,
    required this.renk,
    required this.satirIndex,
    required this.tasSayisi,
    required this.seciliTaslar,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(tasSayisi, (tasIndex) {
          final index = satirIndex * tasSayisi + tasIndex;

          return TasButon(
            numara: '${tasIndex + 1}',
            renk: renk,
            secili: seciliTaslar[index],
            onTap: () => onTap(index),
          );
        }),
      ),
    );
  }
}
class TasButon extends StatelessWidget {
  final String numara;
  final Color renk;
  final bool secili;
  final VoidCallback onTap;

  const TasButon({
    super.key,
    required this.numara,
    required this.renk,
    required this.secili,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 25,
      height: 40,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          color: secili
              ? Colors.black45
              : const Color.fromRGBO(225, 222, 209, 1),
          child: Text(
            '$numara\n.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: renk,
              fontWeight: FontWeight.bold,
              height: 0.6,
            ),
          ),
        ),
      ),
    );
  }
}