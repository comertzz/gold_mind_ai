import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/currency_repository_impl.dart';
import '../../data/repositories/gold_repository_impl.dart';
import '../../data/repositories/ai_market_analysis_service.dart';
import '../../domain/entities/currency.dart';
import '../../domain/entities/currency_history_point.dart';
import '../../domain/entities/gold_price.dart';
import '../../domain/repositories/currency_repository.dart';
import '../../domain/repositories/gold_repository.dart';

part 'app_providers.g.dart';

typedef CurrencyPair = (Currency usd, Currency eur);

@riverpod
http.Client httpClient(Ref ref) => http.Client();

@riverpod
CurrencyRepository currencyRepository(Ref ref) {
  return CurrencyRepositoryImpl(client: ref.watch(httpClientProvider));
}

@riverpod
GoldRepository goldRepository(Ref ref) {
  return GoldRepositoryImpl(client: ref.watch(httpClientProvider));
}

@riverpod
double elazigOffset(Ref ref) => 0.0;

@riverpod
double yearlyInflationEstimate(Ref ref) => 38.1;

@riverpod
AiMarketAnalysisService aiMarketAnalysisService(Ref ref) {
  return AiMarketAnalysisService();
}

@riverpod
Future<CurrencyPair> currencyPair(Ref ref) async {
  final repo = ref.watch(currencyRepositoryProvider);
  final offset = ref.watch(elazigOffsetProvider);

  final usd = await repo.fetchUsdTry();
  final eur = await repo.fetchEurTry();

  return (usd.copyWith(localOffset: offset), eur.copyWith(localOffset: offset));
}

@riverpod
Future<List<GoldPrice>> goldPrices(Ref ref) async {
  final repo = ref.watch(goldRepositoryProvider);
  final offset = ref.watch(elazigOffsetProvider);

  final prices = await repo.fetchGoldPrices();
  return prices.map((e) => e.copyWith(localOffset: offset)).toList();
}

@riverpod
Future<List<CurrencyHistoryPoint>> usdTryHistory(Ref ref) async {
  final repo = ref.watch(currencyRepositoryProvider);
  final offset = ref.watch(elazigOffsetProvider);
  final history = await repo.fetchUsdTryLast30Days();
  return history.map((e) => e.copyWith(localOffset: offset)).toList();
}

@riverpod
class AiMarketSummary extends _$AiMarketSummary {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  Future<void> analyze() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final pair = await ref.read(currencyPairProvider.future);
      final gold = await ref.read(goldPricesProvider.future);
      final inflation = ref.read(yearlyInflationEstimateProvider);
      final service = ref.read(aiMarketAnalysisServiceProvider);

      return service.analyze(
        usd: pair.$1,
        eur: pair.$2,
        goldPrices: gold,
        yearlyInflationEstimate: inflation,
      );
    });
  }
}

@riverpod
class LastUpdatedAt extends _$LastUpdatedAt {
  @override
  DateTime? build() => null;

  void touch() => state = DateTime.now();
}
