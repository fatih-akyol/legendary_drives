import 'package:flutter/material.dart';
import 'core/theme.dart';        // Özel tema ayarlarımız
import 'screens/home_view.dart'; // Yeni giriş ekranımız
import 'screens/list_view.dart'; // Katalog ekranımız (HomeView içinden geçilecek)

void main() {
  // Uygulamanın başladığı yer
  runApp(const LegendaryDrivesApp());
}

class LegendaryDrivesApp extends StatelessWidget {
  const LegendaryDrivesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Sağ üstteki "Debug" yazısını kaldırır
      debugShowCheckedModeBanner: false, 
      
      // Uygulamanın işletim sistemi seviyesindeki başlığı
      title: 'Legendary Drives', 
      
      // Merkezi tema yönetimi: Renk ve stil ayarlarını buradan çeker
      theme: AppTheme.darkTheme, 
      
      // UYGULAMA BAŞLANGIÇ NOKTASI: 
      // Artık uygulama açıldığında doğrudan HomeView ekranı gelecek.
      home: const HomeView(), 
    );
  }
}