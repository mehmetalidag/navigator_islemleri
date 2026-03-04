import 'package:flutter/material.dart';
import 'package:navigator_islemleri/ekranlar/anasayfa.dart';
import 'package:navigator_islemleri/ekranlar/urun_ekle.dart';
import 'ekranlar/giris_sayfasi.dart';

void main() {   
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //uygulama bittikten sonra named route konusuna değinilecek
      initialRoute: "/",
      routes: {
        "/anasayfa": (context) => AnaSayfa(),
        "/urun_ekle": (context) => UrunEkle(),
      },
      debugShowCheckedModeBanner: false,
      home: const GirisSayfasi(),
    );
  }
}
