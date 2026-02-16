import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../widgets/car_card.dart'; // Yeni oluşturduğumuz modüler widget'ı çağırdık

class CarCatalogScreen extends StatelessWidget {
  const CarCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar ayarlarını koruduk ve merkezledik
      appBar: AppBar(
        title: const Text(
          'LEGENDARY DRIVES',
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      
      // GridView.builder kullanarak verimli bir listeleme yapıyoruz
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,      // Yan yana 2 kart gösterilecek
          childAspectRatio: 0.8,  // Kartların dikey/yatay oran dengesi
          crossAxisSpacing: 15,   // Kartlar arası yatay boşluk
          mainAxisSpacing: 15,    // Kartlar arası dikey boşluk
        ),
        itemCount: carList.length, // Veri listemizdeki araba sayısı kadar eleman bas
        itemBuilder: (context, index) {
          // BURASI KRİTİK: Tüm tasarım yükünü CarCard widget'ına devrettik.
          // Sadece o indeksteki araba verisini gönderiyoruz.
          return CarCard(car: carList[index]);
        },
      ),
    );
  }
}