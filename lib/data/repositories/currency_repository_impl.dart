import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/errors/data_exception.dart';
import '../../data/models/frankfurter_latest_response.dart';
import '../../data/models/frankfurter_timeseries_response.dart';
import '../../domain/entities/currency.dart';
import '../../domain/entities/currency_history_point.dart';
import '../../domain/repositories/currency_repository.dart';

class CurrencyRepositoryImpl implements CurrencyRepository {
  final http.Client client;

  const CurrencyRepositoryImpl({required this.client});

  @override
  Future<Currency> fetchUsdTry() => _fetchRate(
        code: 'USD',
        name: 'Dolar',
        base: 'USD',
      );

  @override
  Future<Currency> fetchEurTry() => _fetchRate(
        code: 'EUR',
        name: 'Euro',
        base: 'EUR',
      );

  @override
  Future<List<CurrencyHistoryPoint>> fetchUsdTryLast30Days() async {
    final endDate = DateTime.now();
    final startDate = endDate.subtract(const Duration(days: 30));
    final start = _dateIso(startDate);
    final end = _dateIso(endDate);
    final uri = Uri.parse(
      'https://api.frankfurter.dev/v1/$start..$end?base=USD&symbols=TRY',
    );

    final response = await client.get(uri);
    if (response.statusCode != 200) {
      throw DataException(
        'Frankfurter timeseries hatası (${response.statusCode}): ${response.body}',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final model = FrankfurterTimeSeriesResponse.fromJson(decoded);
    final list = model.rates.entries
        .map(
          (entry) => CurrencyHistoryPoint(
            date: DateTime.parse(entry.key),
            price: entry.value['TRY'] ?? 0,
          ),
        )
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    return list;
  }

  Future<Currency> _fetchRate({
    required String code,
    required String name,
    required String base,
  }) async {
    final uri = Uri.parse(
      'https://api.frankfurter.dev/v1/latest?base=$base&symbols=TRY',
    );

    final response = await client.get(uri);
    if (response.statusCode != 200) {
      throw DataException(
        'Frankfurter API hatası (${response.statusCode}): ${response.body}',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final model = FrankfurterLatestResponse.fromJson(decoded);
    final rateTry = model.rates['TRY'];
    if (rateTry == null) {
      throw const DataException('Frankfurter: TRY bulunamadı.');
    }

    return Currency(code: code, name: name, price: rateTry);
  }

  String _dateIso(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}

