import 'package:flutter/material.dart';

import '../../domain/entities/gold_price.dart';

class GoldPricesList extends StatelessWidget {
  final List<GoldPrice> prices;
  const GoldPricesList({super.key, required this.prices});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: prices
          .map(
            (p) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF4D4732)),
                color: const Color(0xFF1C1B1B),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFD700).withValues(alpha: 0.08),
                    ),
                    child: const Icon(Icons.toll, color: Color(0xFFFFD700)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.title, style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 3),
                        const Text(
                          'GUNCEL PIYASA',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFFD0C6AB),
                            letterSpacing: 0.9,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: p.price.toStringAsFixed(2),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFE5E2E1),
                          ),
                          children: const [
                            TextSpan(
                              text: ' TRY',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFFD0C6AB),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Elazig: ${p.elazigPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Color(0xFFFFD700),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

