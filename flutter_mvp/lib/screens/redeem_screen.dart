import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class RedeemScreen extends StatelessWidget {
  const RedeemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final coins = context.watch<UserProvider>().coinBalance;
    final canRedeem = coins >= 500;
    return Scaffold(
      appBar: AppBar(title: const Text('Redeem')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.loyalty, color: Colors.pink, size: 36),
                    const SizedBox(width: 12),
                    Expanded(child: Text('Balance: $coins coins', style: Theme.of(context).textTheme.titleLarge)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Options'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                _RedeemChip(label: 'Airtime', icon: Icons.phone_android),
                _RedeemChip(label: 'Data', icon: Icons.wifi),
                _RedeemChip(label: 'Gift Cards', icon: Icons.card_giftcard),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: canRedeem ? () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Redeem flow (placeholder)'))); } : null,
                child: const Text('Redeem'),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Minimum 500 coins required to redeem.'),
          ],
        ),
      ),
    );
  }
}

class _RedeemChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _RedeemChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon),
      label: Text(label),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    );
  }
}
