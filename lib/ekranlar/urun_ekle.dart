import 'package:flutter/material.dart';
import 'package:navigator_islemleri/siniflar/urun.dart';
import 'package:navigator_islemleri/siniflar/urun_listesi.dart';

class UrunEkle extends StatefulWidget {
  const UrunEkle({super.key});

  @override
  State<UrunEkle> createState() => _UrunEkleState();
}

class _UrunEkleState extends State<UrunEkle> {
  final TextEditingController _adController = TextEditingController();
  final TextEditingController _fiyatController = TextEditingController();
  final TextEditingController _kategoriController = TextEditingController();

  void urunEkle() {
    String ad = _adController.text.trim();
    String fiyat = _fiyatController.text.trim();
    String kategori = _kategoriController.text.trim();

    if (ad.isNotEmpty && fiyat.isNotEmpty && kategori.isNotEmpty) {
      UrunListesi.urunler.add(
        Urun(ad: ad, fiyat: double.parse(fiyat), kategori: kategori),
      );
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Ürün başarıyla eklendi")));
      _adController.clear();
      _fiyatController.clear();
      _kategoriController.clear();
      Navigator.pop(context, "$kategori kategorisinda $ad adli urun eklendi");
      // uygulama bittikten sonra named route konusuna değinilecek
      // Navigator.pushNamed(context, "/anasayfa");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lütfen tüm alanları doldurun")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ürün Ekle")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Ürün ekleme sayfası"),
            TextField(
              controller: _adController,
              decoration: const InputDecoration(labelText: "Ürün Adı"),
            ),
            TextField(
              controller: _fiyatController,
              decoration: InputDecoration(labelText: "Fiyat"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _kategoriController,
              decoration: InputDecoration(labelText: "Kategori"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: urunEkle, child: const Text("Ürün Ekle")),
          ],
        ),
      ),
    );
  }
}
