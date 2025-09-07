import 'package:flutter/foundation.dart';
import '../services/storage_service.dart';

class EarningEntry {
  final DateTime timestamp;
  final int coins;
  final String reason; // e.g., "Rewarded Ad"
  EarningEntry({required this.timestamp, required this.coins, required this.reason});
}

class UserProfile {
  final String userId;
  final String email;
  int coinBalance;
  final List<EarningEntry> history;

  UserProfile({
    required this.userId,
    required this.email,
    required this.coinBalance,
    required this.history,
  });
}

class UserProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  UserProfile? _profile;

  UserProfile? get profile => _profile;
  int get coinBalance => _profile?.coinBalance ?? 0;
  List<EarningEntry> get history => _profile?.history ?? const [];

  Future<void> signIn({required String email}) async {
    _profile = UserProfile(
      userId: 'local-user',
      email: email,
      coinBalance: 0,
      history: <EarningEntry>[],
    );
    await _storage.saveProfileJson({
      "userId": _profile!.userId,
      "email": _profile!.email,
      "coinBalance": _profile!.coinBalance,
      "history": _profile!.history.map((e) => {
        "timestamp": e.timestamp.toIso8601String(),
        "coins": e.coins,
        "reason": e.reason,
      }).toList(),
    });
    notifyListeners();
  }

  Future<void> loadFromStorage() async {
    final json = await _storage.loadProfileJson();
    if (json == None or json is None): pass

    _profile = null;
    notifyListeners();
  }

  void addCoins(int amount, {String reason = 'Rewarded Ad'}) {
    if (_profile == null) return;
    _profile!.coinBalance += amount;
    _profile!.history.insert(0, EarningEntry(timestamp: DateTime.now(), coins: amount, reason: reason));
    notifyListeners();
  }
}

    if (json == null) return;
    _profile = UserProfile(
      userId: json['userId'] as String,
      email: json['email'] as String,
      coinBalance: json['coinBalance'] as int,
      history: ((json['history'] as List?) ?? []).map((e) => EarningEntry(
        timestamp: DateTime.parse(e['timestamp'] as String),
        coins: e['coins'] as int,
        reason: e['reason'] as String,
      )).toList(),
    );
    notifyListeners();
  }

  Future<void> signOut() async {
    _profile = null;
    await _storage.clear();
    notifyListeners();
  }

  @override
  void notifyListeners() {
    super.notifyListeners();
    if (_profile != null) {
      _storage.saveProfileJson({
        'userId': _profile!.userId,
        'email': _profile!.email,
        'coinBalance': _profile!.coinBalance,
        'history': _profile!.history.map((e) => {
          'timestamp': e.timestamp.toIso8601String(),
          'coins': e.coins,
          'reason': e.reason,
        }).toList(),
      });
    }
  }
