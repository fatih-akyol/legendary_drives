import 'package:flutter/material.dart';
import '../models/car_model.dart';
import '../widgets/info_row.dart'; // Yeni oluşturduğumuz widget'ı import ettik

class CarDetailScreen extends StatelessWidget {
  final Car car; // Hangi arabanın detayına bakacağımızı bu değişken tutuyor

  const CarDetailScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(car.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Üstteki Büyük Resim
            Image.network(
              car.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Marka ve Model İsmi
                  Text(
                    car.brand, 
                    style: const TextStyle(fontSize: 20, color: Colors.redAccent)
                  ),
                  const SizedBox(height: 8),
                  Text(
                    car.name, 
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)
                  ),
                  const Divider(height: 30),
                  
                  // TEKNİK ÖZELLİKLER SATIRI (InfoRow entegre edildi)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InfoRow(
                        icon: Icons.speed, 
                        label: "Maks Hız", 
                        value: car.topSpeed
                      ),
                      InfoRow(
                        icon: Icons.timer, 
                        label: "0-100", 
                        value: car.acceleration
                      ),
                      InfoRow(
                        icon: Icons.bolt, 
                        label: "Güç", 
                        value: car.horsepower
                      ),
                    ],
                  ),
                  
                  const Divider(height: 30),
                  
                  // Hakkında Bölümü
                  const Text(
                    "Hakkında", 
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 10),
                  Text(
                    car.description, 
                    style: const TextStyle(fontSize: 16, height: 1.5)
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}