import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../models/coin_reward.dart';
import '../providers/rewards_provider.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rewardsProvider = context.watch<RewardsProvider>();
    final rewards = rewardsProvider.rewards;
    final totalCoins = rewardsProvider.totalCoins;
    final currentStreakDay = rewardsProvider.currentStreakDay;
    final progress = currentStreakDay / 7;

    return GradientScaffold(
      appBar: AppBar(title: const Text('Daily Rewards')),
      body: ResponsiveContent(
        maxWidth: 900,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            _CoinsHeader(totalCoins: totalCoins),
            const SizedBox(height: 24),
            _StreakProgress(progress: progress, currentDay: currentStreakDay),
            const SizedBox(height: 24),
            Text(
              'Claim your daily rewards',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Come back every day to collect more coins',
              style: TextStyle(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            ...rewards.map((reward) {
              final now = DateTime.now();
              final today = DateTime(now.year, now.month, now.day);
              final rewardDate = DateTime(reward.date.year, reward.date.month, reward.date.day);
              final isToday = rewardDate == today;
              return _RewardTile(
                reward: reward,
                isToday: isToday,
                onClaim: () => rewardsProvider.claimReward(reward.day),
              );
            }),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _CoinsHeader extends StatelessWidget {
  const _CoinsHeader({required this.totalCoins});

  final int totalCoins;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const _CoinIcon(size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$totalCoins Coins',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your total coin balance',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StreakProgress extends StatelessWidget {
  const _StreakProgress({required this.progress, required this.currentDay});

  final double progress;
  final int currentDay;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              'Day $currentDay of 7',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const Spacer(),
            Text(
              '${(progress * 100).toInt()}%',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(7, (index) {
            final day = index + 1;
            final isCompleted = day < currentDay;
            final isCurrent = day == currentDay;
            return _DayDot(day: day, isCompleted: isCompleted, isCurrent: isCurrent);
          }),
        ),
      ],
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({
    required this.day,
    required this.isCompleted,
    required this.isCurrent,
  });

  final int day;
  final bool isCompleted;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isCompleted
            ? AppColors.primary
            : isCurrent
                ? AppColors.primary.withValues(alpha: 0.15)
                : Theme.of(context).colorScheme.surfaceContainerHighest,
        shape: BoxShape.circle,
        border: Border.all(
          color: isCurrent
              ? AppColors.primary
              : Colors.transparent,
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          '$day',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isCompleted
                ? Colors.white
                : isCurrent
                    ? AppColors.primary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _RewardTile extends StatelessWidget {
  const _RewardTile({
    required this.reward,
    required this.isToday,
    required this.onClaim,
  });

  final DailyReward reward;
  final bool isToday;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final canClaim = isToday && !reward.isClaimed;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: reward.isClaimed
                  ? LinearGradient(
                      colors: [
                        Colors.grey.withValues(alpha: 0.3),
                        Colors.grey.withValues(alpha: 0.2),
                      ],
                    )
                  : canClaim
                      ? AppColors.primaryGradient
                      : LinearGradient(
                          colors: [
                            Colors.grey.withValues(alpha: 0.2),
                            Colors.grey.withValues(alpha: 0.1),
                          ],
                        ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: _CoinIcon(
              size: 24,
              color: reward.isClaimed
                  ? (isDark ? AppColors.textMutedDark : AppColors.textMutedLight)
                  : canClaim
                      ? Colors.white
                      : (isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Day ${reward.day}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  reward.isClaimed
                      ? 'Claimed'
                      : canClaim
                          ? 'Tap to claim'
                          : 'Locked',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: reward.isClaimed
                  ? Colors.green.withValues(alpha: 0.1)
                  : canClaim
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : (isDark ? AppColors.cardDarkElevated : AppColors.surfaceLight),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              reward.isClaimed
                  ? 'Claimed'
                  : isToday
                      ? '+${reward.coins}'
                      : 'Locked',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: reward.isClaimed
                    ? AppColors.success
                    : isToday
                        ? AppColors.primary
                        : (isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
              ),
            ),
          ),
          const SizedBox(width: 8),
          if (canClaim)
            FilledButton.icon(
              onPressed: onClaim,
              icon: const Icon(Icons.check_rounded, size: 16),
              label: const Text('Claim'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
        ],
      ),
    );
  }
}

class _CoinIcon extends StatelessWidget {
  const _CoinIcon({this.size = 24, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _CoinPainter(color: color ?? AppColors.primary),
    );
  }
}

class _CoinPainter extends CustomPainter {
  _CoinPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = size.width / 2;

    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0.7)],
        center: const Alignment(-0.3, -0.3),
        radius: 1.2,
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: radius));

    canvas.drawCircle(Offset(cx, cy), radius, paint);

    final innerPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(Offset(cx, cy), radius * 0.7, innerPaint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: '₹',
        style: TextStyle(
          color: Colors.white,
          fontSize: size.width * 0.5,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(cx - textPainter.width / 2, cy - textPainter.height / 2 + 1),
    );
  }

  @override
  bool shouldRepaint(covariant _CoinPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
