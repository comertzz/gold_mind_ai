import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/errors/data_exception.dart';
import '../../data/models/truncgil_today_response.dart';
import '../../domain/entities/gold_price.dart';
import '../../domain/repositories/gold_repository.dart';

class GoldRepositoryImpl implements GoldRepository {
  final http.Client client;

  const GoldRepositoryImpl({required this.client});

  @override
  Future<List<GoldPrice>> fetchGoldPrices() async {
    const url = 'https://finans.truncgil.com/today.json';
    final response = await client.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw DataException(
        'Truncgil API hatası (${response.statusCode}): ${response.body}',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final model = TruncgilTodayResponse.fromJson(decoded);

    final gramSatis = _parseTruncgilNumber(model.gramAltin.sell);
    final ceyrekSatis = _parseTruncgilNumber(model.ceyrekAltin.sell);

    return [
      GoldPrice(title: 'Gram Altın', price: gramSatis),
      GoldPrice(title: 'Çeyrek Altın', price: ceyrekSatis),
    ];
  }

  // Truncgil sayıları ör. "11.041,45" şeklinde döndürür.
  double _parseTruncgilNumber(String raw) {
    final cleaned = raw.replaceAll('.', '').replaceAll(',', '.');
    return double.parse(cleaned);
  }
}

