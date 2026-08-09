import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const _faqs = [
    _Faq(
      question: 'How do I place an order?',
      answer:
          'Browse products, add items to your cart, and proceed to checkout. Choose your shipping address and payment method, then confirm. You will receive an order confirmation instantly.',
    ),
    _Faq(
      question: 'What payment methods are accepted?',
      answer:
          'We accept Cash on Delivery (COD), credit/debit cards, and mobile wallet payments. All transactions are secured with industry-standard encryption.',
    ),
    _Faq(
      question: 'How long does delivery take?',
      answer:
          'Standard delivery takes 3-5 business days. Express delivery (1-2 business days) is available for select locations. You can track your order from the Orders screen.',
    ),
    _Faq(
      question: 'Can I cancel or return an order?',
      answer:
          'You can cancel orders before they are shipped from the Orders screen. Once delivered, items can be returned within 14 days if unused and in original packaging.',
    ),
    _Faq(
      question: 'Do you offer international shipping?',
      answer:
          'Currently, we ship within the United States. International shipping options are coming soon. Sign up for our newsletter to be notified.',
    ),
    _Faq(
      question: 'How do I apply a voucher?',
      answer:
          'Go to the Vouchers section, select an available voucher, and tap Apply. The discount will be reflected at checkout. Only one voucher can be applied per order.',
    ),
    _Faq(
      question: 'Are the product images accurate?',
      answer:
          'We use high-quality images to represent products as accurately as possible. Minor colour variations may occur due to screen settings and lighting conditions.',
    ),
    _Faq(
      question: 'How do I contact customer support?',
      answer:
          'Use the Contact Us page, email support@lootlo.com, or call +1 (555) 123-4567. Our support team is available Monday to Friday, 9 AM - 6 PM.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GradientScaffold(
      appBar: AppBar(title: const Text('FAQ')),
      body: ResponsiveContent(
        maxWidth: 800,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Frequently Asked Questions',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.textDark : AppColors.textLight,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Find answers to common questions about shopping on LootLo.',
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                ),
              ),
              const SizedBox(height: 20),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _faqs.length,
                separatorBuilder: (context, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) => _FaqCard(
                  faq: _faqs[index],
                  index: index,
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

class _FaqCard extends StatefulWidget {
  const _FaqCard({required this.faq, required this.index});

  final _Faq faq;
  final int index;

  @override
  State<_FaqCard> createState() => _FaqCardState();
}

class _FaqCardState extends State<_FaqCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _expanded
              ? AppColors.primary.withValues(alpha: 0.3)
              : scheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: false,
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          onExpansionChanged: (value) => setState(() => _expanded = value),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          title: Text(
            widget.faq.question,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.textDark : AppColors.textLight,
            ),
          ),
          children: [
            Text(
              widget.faq.answer,
              style: TextStyle(
                fontSize: 13,
                height: 1.6,
                color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Faq {
  const _Faq({required this.question, required this.answer});

  final String question;
  final String answer;
}
