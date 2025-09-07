import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../services/rewarded_ads_service.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with SingleTickerProviderStateMixin {
  double playerY = 0; // -1..1 from center
  double velocity = 0;
  double gravity = -4.5; // per second^2
  bool isPlaying = false;
  int score = 0;
  Timer? _timer;

  void _start() {
    setState(() {
      playerY = 0;
      velocity = 0;
      score = 0;
      isPlaying = true;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      setState(() {
        velocity += gravity * 0.016;
        playerY += velocity * 0.016;
        score += 1;
        if (playerY < -1 || playerY > 1) {
          isPlaying = false;
          _timer?.cancel();
          _showGameOver();
        }
      });
    });
  }

  void _jump() {
    if (!isPlaying) return _start();
    setState(() {
      velocity = 1.8; // impulse up
    });
  }

  Future<void> _watchAd() async {
    final ok = await RewardedAdsService.showDummyRewardedAd(context);
    if (ok && mounted) {
      context.read<UserProvider>().addCoins(10, reason: 'Rewarded Ad');
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('+10 coins added')));
    }
  }

  void _showGameOver() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Game Over'),
        content: Text('Score: $score'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          ElevatedButton(onPressed: () { Navigator.pop(context); _start(); }, child: const Text('Retry')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: _jump,
      child: Scaffold(
        appBar: AppBar(title: const Text('Tap to Jump')), 
        body: Column(
          children: [
            Expanded(
              child: Container(
                color: Colors.lightBlue.shade100,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment(0, playerY.clamp(-1.2, 1.2)),
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0,3))],
                        ),
                        child: const Icon(Icons.pets, color: Colors.white, size: 36),
                      ),
                    ),
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Chip(label: Text('Score: $score')),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _watchAd,
                      icon: const Icon(Icons.ondemand_video),
                      label: const Text('Watch Ad (+10 coins)'),
                    ),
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
