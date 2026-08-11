import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/coin_reward.dart';

class RewardsProvider extends ChangeNotifier {
  static const String _boxName = 'rewards';
  static const String _dailyKey = 'daily_rewards';
  static const String _streakStartKey = 'streak_start';
  static const int coinsPerPkr = 100;
  static const int pkrValuePer100Coins = 10;

  List<DailyReward> _rewards = [];
  bool _isLoading = false;
  int _redeemedCoins = 0;
  DateTime? _streakStartDate;

  List<DailyReward> get rewards => List.unmodifiable(_rewards);

  int get totalCoins =>
      _rewards.fold(0, (sum, r) => sum + (r.isClaimed ? r.coins : 0)) -
      _redeemedCoins;

  int get redeemableCoins =>
      _rewards.fold(0, (sum, r) => sum + (r.isClaimed ? r.coins : 0)) -
      _redeemedCoins;

  int get maxDiscountPkr =>
      (redeemableCoins / coinsPerPkr).floor() * pkrValuePer100Coins;

  int get currentStreakDay {
    if (_rewards.isEmpty) return 1;
    final claimedDays = _rewards.where((r) => r.isClaimed).toList();
    if (claimedDays.isEmpty) return 1;
    return claimedDays.length + 1;
  }

  bool get hasUnclaimedToday {
    if (_rewards.isEmpty) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final todayIndex = _rewards.indexWhere((r) {
      final d = DateTime(r.date.year, r.date.month, r.date.day);
      return d == today;
    });
    if (todayIndex < 0 || todayIndex >= _rewards.length) return false;
    return !_rewards[todayIndex].isClaimed;
  }

  bool get isLoading => _isLoading;

  int get claimableDay {
    if (_rewards.isEmpty) return 1;
    final claimed = _rewards.where((r) => r.isClaimed).toList();
    if (claimed.isEmpty) return 1;
    final lastClaimed = claimed.last;
    if (lastClaimed.claimedAt == null) return claimed.length + 1;
    final nextClaimTime = lastClaimed.claimedAt!.add(const Duration(hours: 24));
    final now = DateTime.now();
    if (now.isAfter(nextClaimTime) || now == nextClaimTime) {
      return claimed.length + 1;
    }
    return claimed.length;
  }

  @visibleForTesting
  List<DailyReward> get debugRewards => _rewards;

  RewardsProvider() {
    _rewards = _generateDefaultRewards();
  }

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    try {
      final box = Hive.box(_boxName);
      final stored = box.get(_dailyKey) as String?;
      final streakStart = box.get(_streakStartKey) as String?;
      if (stored != null) {
        final List<dynamic> decoded = jsonDecode(stored);
        _rewards = decoded
            .map((e) => DailyReward(
                  day: e['day'] as int,
                  coins: e['coins'] as int,
                  isClaimed: e['isClaimed'] as bool,
                  date: DateTime.parse(e['date'] as String),
                  claimedAt: e['claimedAt'] != null
                      ? DateTime.parse(e['claimedAt'] as String)
                      : null,
                ))
            .toList();
      } else {
        _rewards = _generateDefaultRewards();
        _streakStartDate = DateTime.now();
        await _save();
      }
      if (streakStart != null) {
        _streakStartDate = DateTime.tryParse(streakStart);
      }
      _checkStreakReset();
    } catch (e) {
      _rewards = _generateDefaultRewards();
      _streakStartDate = DateTime.now();
    }

    _isLoading = false;
    notifyListeners();
  }

  List<DailyReward> _generateDefaultRewards() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(7, (index) {
      final day = index + 1;
      final coins = day * 10;
      return DailyReward(
        day: day,
        coins: coins,
        isClaimed: false,
        date: today,
      );
    });
  }

  void _checkStreakReset() {
    if (_streakStartDate == null) return;
    final now = DateTime.now();
    final streakStart = DateTime(
      _streakStartDate!.year,
      _streakStartDate!.month,
      _streakStartDate!.day,
    );
    final daysSinceStart = now.difference(streakStart).inDays;
    if (daysSinceStart >= 7) {
      _rewards = _generateDefaultRewards();
      _streakStartDate = now;
      _save();
    }
  }

  Future<void> claimReward(int day) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final index = day - 1;
    if (index < 0 || index >= _rewards.length) return;
    if (_rewards[index].isClaimed) return;
    if (day != claimableDay) return;

    _rewards[index] = _rewards[index].copyWith(
      isClaimed: true,
      date: today,
      claimedAt: now,
    );
    await _save();
    notifyListeners();
  }

  Future<int> redeemCoins(int coins) async {
    final available = redeemableCoins;
    if (available <= 0) return 0;
    final actualRedeem = coins > available ? available : coins;
    _redeemedCoins += actualRedeem;
    await _save();
    notifyListeners();
    return actualRedeem;
  }

  Future<void> _save() async {
    try {
      final box = Hive.box(_boxName);
      final encoded = jsonEncode(
        _rewards.map((r) => {
              'day': r.day,
              'coins': r.coins,
              'isClaimed': r.isClaimed,
              'date': r.date.toIso8601String(),
              'claimedAt': r.claimedAt?.toIso8601String(),
            }).toList(),
      );
      await box.put(_dailyKey, encoded);
      if (_streakStartDate != null) {
        await box.put(_streakStartKey, _streakStartDate!.toIso8601String());
      }
    } catch (e) {
      // ignore save errors
    }
  }
}
