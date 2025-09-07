import 'package:flutter/material.dart';

class RewardedAdsService {
  static Future<bool> showDummyRewardedAd(BuildContext context) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _AdDialog(),
    );
    return true; // always reward for dummy
  }
}

class _AdDialog extends StatefulWidget {
  const _AdDialog();

  @override
  State<_AdDialog> createState() => _AdDialogState();
}

class _AdDialogState extends State<_AdDialog> {
  int secondsLeft = 2;

  @override
  void initState() {
    super.initState();
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() => secondsLeft -= 1);
      return secondsLeft > 0;
    }).then((_) {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Rewarded Ad'),
      content: Row(
        children: [
          const CircularProgressIndicator(),
          const SizedBox(width: 12),
          Text('Watching... $secondsLeft'),
        ],
      ),
    );
  }
}
