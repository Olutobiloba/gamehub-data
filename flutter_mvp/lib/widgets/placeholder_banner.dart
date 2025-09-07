import 'package:flutter/material.dart';

class PlaceholderBanner extends StatelessWidget {
  const PlaceholderBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      width: double.infinity,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: const Center(
        child: Text('Banner Ad (Placeholder)', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
