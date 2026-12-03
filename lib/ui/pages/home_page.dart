import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../presentation/providers/app_providers.dart';
import '../widgets/gold_prices_list.dart';
import '../widgets/price_card.dart';
import '../widgets/usd_try_chart.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencyPairAsync = ref.watch(currencyPairProvider);
    final goldPricesAsync = ref.watch(goldPricesProvider);
    final historyAsync = ref.watch(usdTryHistoryProvider);
    final aiSummaryAsync = ref.watch(aiMarketSummaryProvider);
    final lastUpdatedAt = ref.watch(lastUpdatedAtProvider);

    Future<void> refreshAll() async {
      await Future.wait([
        ref.refresh(currencyPairProvider.future),
        ref.refresh(goldPricesProvider.future),
        ref.refresh(usdTryHistoryProvider.future),
      ]);
      ref.read(lastUpdatedAtProvider.notifier).touch();
    }

    final hasAllData =
        currencyPairAsync.hasValue &&
        goldPricesAsync.hasValue &&
        historyAsync.hasValue;
    if (lastUpdatedAt == null && hasAllData) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (ref.read(lastUpdatedAtProvider) == null) {
          ref.read(lastUpdatedAtProvider.notifier).touch();
        }
      });
    }

    return Scaffold(
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFE16D), Color(0xFFE9C400)],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: FloatingActionButton(
          onPressed: () => ref.read(aiMarketSummaryProvider.notifier).analyze(),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: const Icon(Icons.analytics, color: Color(0xFF221B00)),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 20),
        decoration: BoxDecoration(
          color: const Color(0xAA1C1B1B),
          border: Border(
            top: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _BottomNavItem(
              icon: Icons.account_balance_wallet,
              label: 'Vault',
              active: true,
            ),
            _BottomNavItem(icon: Icons.show_chart, label: 'Markets'),
            _BottomNavItem(icon: Icons.psychology, label: 'Analysis'),
            _BottomNavItem(icon: Icons.settings, label: 'Settings'),
          ],
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refreshAll,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            children: [
              _TopHeader(lastUpdatedAt: lastUpdatedAt),
              const SizedBox(height: 18),
              currencyPairAsync.when(
                data: (pair) => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: PriceCard(
                        title: 'Dolar',
                        subtitle: 'UNITED STATES DOLLAR',
                        icon: Icons.attach_money,
                        currency: pair.$1,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: PriceCard(
                        title: 'Euro',
                        subtitle: 'EURO ZONE',
                        icon: Icons.euro,
                        currency: pair.$2,
                      ),
                    ),
                  ],
                ),
                loading: () => const _SectionLoader(),
                error: (error, stackTrace) =>
                    _SectionError(message: 'Doviz yuklenemedi: $error'),
              ),
              const SizedBox(height: 16),
              historyAsync.when(
                data: (points) => UsdTryChart(points: points),
                loading: () => const _SectionLoader(),
                error: (error, stackTrace) =>
                    _SectionError(message: 'Grafik verisi yuklenemedi: $error'),
              ),
              const SizedBox(height: 20),
              Text(
                'Gold & Commodities',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 10),
              goldPricesAsync.when(
                data: (prices) => GoldPricesList(prices: prices),
                loading: () => const _SectionLoader(),
                error: (error, stackTrace) =>
                    _SectionError(message: 'Altin yuklenemedi: $error'),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                  ),
                  gradient: const LinearGradient(
                    colors: [Color(0x552A2A2A), Color(0x44353534)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD700),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.psychology,
                            color: Color(0xFF221B00),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'AI Market Sentiment',
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: aiSummaryAsync.isLoading
                            ? null
                            : () => ref
                                  .read(aiMarketSummaryProvider.notifier)
                                  .analyze(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFD700),
                          foregroundColor: const Color(0xFF221B00),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.auto_awesome),
                        label: Text(
                          aiSummaryAsync.isLoading
                              ? 'AI Analiz hazirlaniyor...'
                              : 'View Full Analysis',
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    aiSummaryAsync.when(
                      data: (summary) {
                        if (summary == null || summary.isEmpty) {
                          return const Text(
                            'Model yorumu henuz olusturulmadi.',
                            style: TextStyle(color: Color(0xFFD0C6AB)),
                          );
                        }
                        return Text(
                          summary,
                          style: const TextStyle(height: 1.5),
                        );
                      },
                      loading: () => const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                      error: (error, stackTrace) => Text(
                        'AI analiz alinamadi: $error',
                        style: const TextStyle(color: Color(0xFFFFB4AB)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopHeader extends StatelessWidget {
  final DateTime? lastUpdatedAt;
  const _TopHeader({this.lastUpdatedAt});

  @override
  Widget build(BuildContext context) {
    final timeText = lastUpdatedAt == null
        ? '--:--'
        : DateFormat('HH:mm').format(lastUpdatedAt!);
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0x334D4732)),
            color: const Color(0xFF2A2A2A),
          ),
          child: const Icon(Icons.person, color: Color(0xFFD0C6AB), size: 20),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Sovereign Vault',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFFFFD700),
              letterSpacing: -0.4,
            ),
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, color: Color(0xFF999077)),
        ),
        Text(
          timeText,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFFD0C6AB),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFFFFD700) : const Color(0xFF999077);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SectionLoader extends StatelessWidget {
  const _SectionLoader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF1C1B1B),
      ),
      child: const CircularProgressIndicator(),
    );
  }
}

class _SectionError extends StatelessWidget {
  final String message;
  const _SectionError({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFFFB4AB).withValues(alpha: 0.5),
        ),
      ),
      child: Text(message, style: const TextStyle(color: Color(0xFFFFB4AB))),
    );
  }
}
