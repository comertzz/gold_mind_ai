import 'package:flutter/material.dart';

import '../../domain/entities/currency.dart';
import 'elazig_price_widget.dart';

class PriceCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Currency currency;

  const PriceCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFD700).withValues(alpha: 0.14)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x662A2A2A), Color(0x55353534)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFFD0C6AB),
                        letterSpacing: 1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
              Icon(icon, color: const Color(0xFFFFD700)),
            ],
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              text: currency.price.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: Color(0xFFE5E2E1),
                letterSpacing: -0.5,
              ),
              children: const [
                TextSpan(
                  text: ' TRY',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFD0C6AB),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ElazigPriceWidget(elazigPrice: currency.elazigPrice),
        ],
      ),
    );
  }
}

