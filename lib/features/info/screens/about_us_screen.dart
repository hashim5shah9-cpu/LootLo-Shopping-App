import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GradientScaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: ResponsiveContent(
        maxWidth: 800,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionTitle(title: 'Our Mission', isDark: isDark),
              const SizedBox(height: 12),
              _BodyText(
                text: 'At LootLo, our mission is to make premium shopping accessible, enjoyable, and transparent for everyone. We believe great products should not come with a complicated checkout or hidden costs.',
                isDark: isDark,
              ),
              const SizedBox(height: 24),
              _SectionTitle(title: 'Our Vision', isDark: isDark),
              const SizedBox(height: 12),
              _BodyText(
                text: 'We aim to become the most trusted digital marketplace where quality meets value. By partnering with brands that care about craftsmanship and sustainability, we want to redefine how people discover and buy everyday essentials.',
                isDark: isDark,
              ),
              const SizedBox(height: 24),
              _SectionTitle(title: 'Our Values', isDark: isDark),
              const SizedBox(height: 12),
              _ValueItem(
                icon: Icons.verified_rounded,
                title: 'Trust',
                text: 'Honest pricing, real reviews, and secure payments.',
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              _ValueItem(
                icon: Icons.public_rounded,
                title: 'Accessibility',
                text: 'A smooth experience across mobile, tablet and desktop.',
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              _ValueItem(
                icon: Icons.eco_rounded,
                title: 'Sustainability',
                text: 'Curating eco-friendly brands and reducing packaging waste.',
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              _ValueItem(
                icon: Icons.support_agent_rounded,
                title: 'Support',
                text: 'Real humans behind every ticket, chat and call.',
                isDark: isDark,
              ),
              const SizedBox(height: 32),
              Center(
                child: FilledButton.icon(
                  onPressed: () => context.go('/contact'),
                  icon: const Icon(Icons.mail_outline_rounded, size: 18),
                  label: const Text('Get in Touch'),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.isDark});

  final String title;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: isDark ? AppColors.textDark : AppColors.textLight,
        letterSpacing: -0.2,
      ),
    );
  }
}

class _BodyText extends StatelessWidget {
  const _BodyText({required this.text, required this.isDark});

  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        height: 1.7,
        color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
      ),
    );
  }
}

class _ValueItem extends StatelessWidget {
  const _ValueItem({
    required this.icon,
    required this.title,
    required this.text,
    required this.isDark,
  });

  final IconData icon;
  final String title;
  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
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
