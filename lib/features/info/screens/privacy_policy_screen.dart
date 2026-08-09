import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GradientScaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: ResponsiveContent(
        maxWidth: 800,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionTitle(title: 'Privacy Policy', isDark: isDark),
              const SizedBox(height: 8),
              _UpdatedText(text: 'Last updated: January 2026', isDark: isDark),
              const SizedBox(height: 24),
              _BodyText(
                text: 'At LootLo, we take your privacy seriously. This policy explains how we collect, use, and protect your personal information when you use our app.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Information We Collect', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'We collect information you provide directly, such as your name, email, phone number, shipping address, and payment details when you place an order. We also collect usage data like app interactions, device information, and log data to improve our services.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'How We Use Your Information', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'Your data is used to process orders, personalize recommendations, improve app performance, and communicate important updates. We do not sell your personal data to third parties.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Data Security', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'We implement encryption, secure servers, and regular audits to protect your data. Sensitive payment information is processed by trusted payment providers and is not stored on our servers.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Your Rights', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'You can request access, correction, or deletion of your personal data at any time. Contact us at privacy@lootlo.com for privacy-related requests.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Cookies & Tracking', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'We use local storage and analytics to enhance your experience. You can disable non-essential tracking through your device settings.',
                isDark: isDark,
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
        fontSize: 18,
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
        fontSize: 14,
        height: 1.7,
        color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
      ),
    );
  }
}

class _UpdatedText extends StatelessWidget {
  const _UpdatedText({required this.text, required this.isDark});

  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
      ),
    );
  }
}
