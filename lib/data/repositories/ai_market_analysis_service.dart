import 'package:google_generative_ai/google_generative_ai.dart';

import '../../core/errors/data_exception.dart';
import '../../domain/entities/currency.dart';
import '../../domain/entities/gold_price.dart';

class AiMarketAnalysisService {
  static const _geminiApiKey = String.fromEnvironment('GEMINI_API_KEY');
  static const _modelName = String.fromEnvironment(
    'GEMINI_MODEL',
    defaultValue: 'gemini-1.5-flash',
  );

  Future<String> analyze({
    required Currency usd,
    required Currency eur,
    required List<GoldPrice> goldPrices,
    required double yearlyInflationEstimate,
  }) async {
    if (_geminiApiKey.isEmpty) {
      throw const DataException(
        'AI analiz için GEMINI_API_KEY tanımlanmamış. '
        'Uygulamayı --dart-define=GEMINI_API_KEY=... ile çalıştırın.',
      );
    }

    final model = GenerativeModel(model: _modelName, apiKey: _geminiApiKey);
    final prompt = _buildPrompt(
      usd: usd,
      eur: eur,
      goldPrices: goldPrices,
      yearlyInflationEstimate: yearlyInflationEstimate,
    );

    final response = await model.generateContent([Content.text(prompt)]);
    final text = response.text?.trim();
    if (text == null || text.isEmpty) {
      throw const DataException('AI modelinden geçerli analiz metni alınamadı.');
    }
    return text;
  }

  String _buildPrompt({
    required Currency usd,
    required Currency eur,
    required List<GoldPrice> goldPrices,
    required double yearlyInflationEstimate,
  }) {
    final gram = goldPrices.firstWhere(
      (e) => e.title.toLowerCase().contains('gram'),
      orElse: () => const GoldPrice(title: 'Gram Altın', price: 0),
    );
    final ceyrek = goldPrices.firstWhere(
      (e) => e.title.toLowerCase().contains('çeyrek') || e.title.toLowerCase().contains('ceyrek'),
      orElse: () => const GoldPrice(title: 'Çeyrek Altın', price: 0),
    );

    return '''
Sen deneyimli bir finans asistanısın. Aşağıdaki güncel piyasa verilerini kullanarak Türkçe, sade ve yatırım tavsiyesi içermeyen kısa bir piyasa özeti yaz.

Veriler:
- USD/TRY: ${usd.price.toStringAsFixed(4)}
- EUR/TRY: ${eur.price.toStringAsFixed(4)}
- Gram Altın: ${gram.price.toStringAsFixed(2)} TRY
- Çeyrek Altın: ${ceyrek.price.toStringAsFixed(2)} TRY
- Elazığ lokal farkı (kur): ${usd.localOffset.toStringAsFixed(2)}
- Yıllık enflasyon tahmini (yaklaşık): %${yearlyInflationEstimate.toStringAsFixed(1)}

Beklenen çıktı:
1) 3-4 cümlelik genel piyasa özeti
2) Kur ve altın için kısa risk/oynaklık notu
3) "Bu metin yatırım tavsiyesi değildir." uyarısı
''';
  }
}

