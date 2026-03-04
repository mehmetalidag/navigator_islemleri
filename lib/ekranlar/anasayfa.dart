import 'package:flutter/material.dart';
import 'package:navigator_islemleri/ekranlar/urun_ekle.dart';
import 'package:navigator_islemleri/siniflar/urun_listesi.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  bool _fiyatGizle = false;
  bool _fiyatlariBoya = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ana Sayfa")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home, size: 50),
            const Text("Hoşgeldiniz!"),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Ürünlerimiz: ${UrunListesi.urunler.length} adet"),
                Row(
                  children: [
                    Checkbox(
                      value: _fiyatGizle,
                      onChanged: (value) {
                        setState(() {
                          _fiyatGizle = value!;
                        });
                      },
                    ),
                    const Text("Fiyatları Gizle"),
                  ],
                ),
                Row(
                  children: [
                    Switch(
                      value: _fiyatlariBoya,
                      onChanged: (value) {
                        setState(() {
                          _fiyatlariBoya = value;
                        });
                      },
                    ),
                    const Text("Fiyatları Kızart"),
                  ],
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: UrunListesi.urunler.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      onTap: () {
                        detaySayfasinaGit(index);
                      },
                      onLongPress: () {
                        setState(() {
                          urunSil(index);
                        });
                      },
                      title: Text(UrunListesi.urunler[index].ad),
                      subtitle: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  "Kategori: ${UrunListesi.urunler[index].kategori}",
                            ),
                            if (!_fiyatGizle)
                              TextSpan(
                                text:
                                    " - Fiyat: ${UrunListesi.urunler[index].fiyat} TL",
                                style: TextStyle(
                                  color: _fiyatlariBoya
                                      ? const Color.fromARGB(255, 255, 17, 0)
                                      : Colors.black,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final sonuc = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const UrunEkle()),
          );

          if (!mounted) return;

          if (sonuc != null) {
            ScaffoldMessenger.of(
              // ignore: use_build_context_synchronously
              context,
            ).showSnackBar(SnackBar(content: Text(sonuc)));
          }
          // uygulama bittikten sonra named route konusuna değinilecek
          // Navigator.pushNamed(context, "/urun_ekle");
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void detaySayfasinaGit(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(UrunListesi.urunler[index].ad),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Kategori: ${UrunListesi.urunler[index].kategori}"),
              Text("Fiyat: ${UrunListesi.urunler[index].fiyat} TL"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Kapat"),
            ),
          ],
        );
      },
    );
  }

  void urunSil(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Ürünü Sil"),
          content: const Text("Bu ürünü silmek istediğinize emin misiniz?"),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  UrunListesi.urunler.removeAt(index);
                });
                Navigator.pop(context);
              },
              child: const Text("Evet"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Hayır"),
            ),
          ],
        );
      },
    );
  }
}
