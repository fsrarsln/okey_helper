import 'package:flutter/material.dart';



class Home extends StatefulWidget {
  const Home({
    super.key,
  });

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  static MaterialColor renk = Colors.red;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('101 Taş Hesapla'),
          centerTitle: true,
          shadowColor: Colors.indigo,
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SecondRoute()),
                  );
                },
                icon: Icon(Icons.question_mark_rounded)),
          ],
        ),
        body: const TasEkrani());
  }
}

class SecondRoute extends StatelessWidget {
  const SecondRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('101 Okey Nasıl Oynanır'),
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back)),
        shadowColor: Colors.indigo,

      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Text('dağıtıcı her oyuncuya 21 taş dağıtır'
              ' ve sağ kolundakine 22 taş verir.\n'
              ' Oyuncu taş çektikten sonra eğer elindeki'
              ' serilerin toplamı 101 sayısına ulaşıyorsa'
              ' elini açabilir (dizdiği serileri masanın'
              ' üstüne koyar).',
            style: TextStyle(fontSize: 30,
              fontWeight: FontWeight.bold,),
          ),
        ),
      ),
    );
  }
}

class TasEkrani extends StatefulWidget {
  const TasEkrani({
    super.key,
  });

  @override
  State<TasEkrani> createState() => TasEkraniState();
}

class TasEkraniState extends State<TasEkrani> {
  static List secilenTasList = [];
  static double sum = 0;
  String text = '';

  void tasTopla() {
    setState(() {
      TasEkraniState.sum =
          TasEkraniState.secilenTasList.fold(0, (a, b) => a + b);
      if (TasEkraniState.sum > 100) {
        HomeState.renk = Colors.green;
        text = 'EL AÇAR';
      } else {
        HomeState.renk = Colors.red;
        text = 'el açmaz';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //Taşlar
            Padding(
              padding:
              const EdgeInsets.only(top: 10, bottom: 10, left: 5, right: 5),
              child: Center(
                child: Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  alignment: WrapAlignment.center,
                  children: [
                    for (var i = 1; i < 14; i++)
                      SizedBox(
                        width: 50,
                        height: 80,
                        child: Ink(
                          color: const Color.fromRGBO(241, 226, 182, 1.0),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                TasEkraniState.secilenTasList.add(i);
                                //print(TasEkraniState.secilenTasList);
                                tasTopla();
                              });
                            },
                            onLongPress: () {},
                            splashColor: Colors.black,
                            child: Container(
                              width: 40,
                              height: 70,
                              alignment: Alignment.center,
                              child: Text(
                                textAlign: TextAlign.center,
                                '$i\n.',
                                style: const TextStyle(
                                  fontSize: 36,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  height: 0.6,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            //Seçilen Taşlar
            Padding(
              padding:
              const EdgeInsets.only(top: 10, bottom: 10, left: 5, right: 5),
              child: Center(
                child: Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  alignment: WrapAlignment.center,
                  children: [
                    for (var j = 0;
                    j < TasEkraniState.secilenTasList.length;
                    j++)
                      SizedBox(
                        width: 50,
                        height: 80,
                        child: Ink(
                          color: const Color.fromRGBO(241, 226, 182, 1.0),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                TasEkraniState.secilenTasList.removeAt(j);
                                tasTopla();
                              });
                            },
                            splashColor: Colors.black,
                            child: Container(
                              width: 40,
                              height: 70,
                              alignment: Alignment.center,
                              child: Text(
                                textAlign: TextAlign.center,
                                '${TasEkraniState.secilenTasList[j]}\n.',
                                style: TextStyle(
                                  fontSize: 36,
                                  color: HomeState.renk,
                                  fontWeight: FontWeight.bold,
                                  height: 0.6,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            //TOPLAM
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  children: [
                    if (sum != 0)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '$sum',
                            style: TextStyle(
                              color: HomeState.renk,
                              fontWeight: FontWeight.bold,
                              fontSize: 35,
                            ),
                          ),
                          Text(
                            text,
                            style: TextStyle(
                              color: HomeState.renk,
                              fontWeight: FontWeight.bold,
                              fontSize: 35,
                            ),
                          ),

                          //Sıfırla butonu
                          ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  TasEkraniState.secilenTasList.clear();
                                  TasEkraniState.sum = 0;
                                });
                              },
                              child: const Text('Sıfırla')),
                        ],
                      )
                  ],
                )),
          ],
        ),
      ],
    );
  }
}
