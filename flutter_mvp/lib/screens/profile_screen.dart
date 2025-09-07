import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Leaderboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (user != null) ...[
              ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(user.email),
                subtitle: Text('Coins: ${user.coinBalance}'),
                trailing: OutlinedButton(
                  onPressed: () => context.read<UserProvider>().signOut(),
                  child: const Text('Sign out'),
                ),
              ),
            ] else ...[
              const Text('Not signed in')
            ],
            const SizedBox(height: 16),
            Text('Leaderboard', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: const [
                  _LeaderboardTile(rank: 1, name: 'Alex', coins: 1240),
                  _LeaderboardTile(rank: 2, name: 'Sam', coins: 980),
                  _LeaderboardTile(rank: 3, name: 'Riley', coins: 720),
                  _LeaderboardTile(rank: 4, name: 'Jordan', coins: 610),
                  _LeaderboardTile(rank: 5, name: 'Casey', coins: 505),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeaderboardTile extends StatelessWidget {
  final int rank;
  final String name;
  final int coins;
  const _LeaderboardTile({required this.rank, required this.name, required this.coins});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text('$rank')),
      title: Text(name),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.monetization_on, color: Colors.amber),
        const SizedBox(width: 4),
        Text('$coins'),
      ]),
    );
  }
}
