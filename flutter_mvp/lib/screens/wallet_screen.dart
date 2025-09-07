import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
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
                    const Icon(Icons.monetization_on, color: Colors.amber, size: 36),
                    const SizedBox(width: 12),
                    Text('Coins: ${provider.coinBalance}', style: Theme.of(context).textTheme.headlineMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Earnings History', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Expanded(
              child: provider.history.isEmpty
                  ? const Center(child: Text('No history yet'))
                  : ListView.separated(
                      itemCount: provider.history.length,
                      separatorBuilder: (_, __) => const Divider(height: 0),
                      itemBuilder: (context, i) {
                        final e = provider.history[i];
                        return ListTile(
                          leading: const Icon(Icons.add_circle, color: Colors.green),
                          title: Text('+${e.coins} coins - ${e.reason}'),
                          subtitle: Text(e.timestamp.toLocal().toString()),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
