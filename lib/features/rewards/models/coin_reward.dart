class DailyReward {
  const DailyReward({
    required this.day,
    required this.coins,
    required this.isClaimed,
    required this.date,
    this.claimedAt,
  });

  final int day;
  final int coins;
  final bool isClaimed;
  final DateTime date;
  final DateTime? claimedAt;

  DailyReward copyWith({
    int? day,
    int? coins,
    bool? isClaimed,
    DateTime? date,
    DateTime? claimedAt,
  }) =>
      DailyReward(
        day: day ?? this.day,
        coins: coins ?? this.coins,
        isClaimed: isClaimed ?? this.isClaimed,
        date: date ?? this.date,
        claimedAt: claimedAt ?? this.claimedAt,
      );
}
