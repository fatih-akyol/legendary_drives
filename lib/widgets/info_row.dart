import 'package:flutter/material.dart';
import '../core/constants.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // İkon kısmı
        Icon(
          icon,
          color: AppConstants.primaryColor,
          size: 28,
        ),
        const SizedBox(height: 8),
        // Bilgi Başlığı (Hız, Güç vb.)
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        // Gerçek Veri (330 km/h vb.)
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}