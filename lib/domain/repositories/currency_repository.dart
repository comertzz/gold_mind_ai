import '../entities/currency.dart';
import '../entities/currency_history_point.dart';

abstract class CurrencyRepository {
  Future<Currency> fetchUsdTry();
  Future<Currency> fetchEurTry();
  Future<List<CurrencyHistoryPoint>> fetchUsdTryLast30Days();
}

