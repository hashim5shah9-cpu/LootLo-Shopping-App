import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GradientScaffold(
      appBar: AppBar(title: const Text('Terms & Conditions')),
      body: ResponsiveContent(
        maxWidth: 800,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionTitle(title: 'Terms & Conditions', isDark: isDark),
              const SizedBox(height: 8),
              _UpdatedText(text: 'Last updated: January 2026', isDark: isDark),
              const SizedBox(height: 24),
              _BodyText(
                text: 'By using LootLo, you agree to the following terms. Please read them carefully before placing an order.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Account Responsibility', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'You are responsible for maintaining the confidentiality of your account credentials. Notify us immediately of any unauthorized use.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Orders & Payments', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'All orders are subject to product availability and confirmation. Prices are displayed in USD and include applicable taxes. We reserve the right to cancel orders in case of pricing errors or stock issues.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Shipping & Delivery', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'Delivery times are estimates and may vary. We are not liable for delays caused by carriers or external events. Risk of loss passes to you upon delivery.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Returns & Refunds', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'Items may be returned within 14 days of delivery if unused and in original packaging. Refunds are processed within 5-10 business days after inspection.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Limitation of Liability', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'LootLo is not liable for indirect, incidental, or consequential damages arising from the use or inability to use our services.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Changes to Terms', isDark: isDark),
              const SizedBox(height: 8),
              _BodyText(
                text: 'We may update these terms periodically. Continued use of the app after changes implies acceptance of the revised terms.',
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
