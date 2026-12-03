import 'package:flutter/material.dart';

class ElazigPriceWidget extends StatelessWidget {
  final double elazigPrice;
  const ElazigPriceWidget({super.key, required this.elazigPrice});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD700).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFFD700).withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Elazığ Fiyatı',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFFFFD700),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            elazigPrice.toStringAsFixed(2),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFFFFD700),
            ),
          ),
        ],
      ),
    );
  }
}

