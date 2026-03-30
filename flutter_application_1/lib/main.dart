  import 'package:flutter/material.dart';

  void main() => runApp(MyApp());

  class MyApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(title: "Temal Measjlaşma Uygulamsı", home: Iskele());
    }
  }

  class Iskele extends StatelessWidget {
    const Iskele({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text("Mesajlaşma Uygulaması Arayüzü")),
        body: AnaEkran(),
      );
    }
  }

  class AnaEkran extends StatefulWidget {
    @override
    State<AnaEkran> createState() => _AnaEkranState();
  }

  class _AnaEkranState extends State<AnaEkran> {
    TextEditingController t1 = TextEditingController();
    List mesajListesi = [];

    mesajlariEkle(String mesaj) {
      setState(() {
        mesajListesi.insert(0, mesaj);
        t1.clear();
      });
    }

    @override
    Widget build(BuildContext context) {
      return Container(
        margin: EdgeInsets.all(20),
        child: Column(
          children: <Widget>[
            Flexible(
              child: ListView.builder(
                reverse: true,
                itemCount: mesajListesi.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(mesajListesi[index]));
                },
              ),
            ),
            Row(
              children: <Widget>[
                Flexible(
                  child: TextField(
                    onSubmitted: mesajlariEkle,
                    controller: t1,
                    decoration: InputDecoration(hintText: "Mesajınızı Giriniz"),
                  ),
                ),
                ElevatedButton(
                  onPressed: mesajlariEkle(t1.text),
                  child: Text("Gönder"),
                ),
              ],
            ),
          ],
        ),
      );
    }
  }
