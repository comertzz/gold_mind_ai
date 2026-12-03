// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(httpClient)
final httpClientProvider = HttpClientProvider._();

final class HttpClientProvider
    extends $FunctionalProvider<http.Client, http.Client, http.Client>
    with $Provider<http.Client> {
  HttpClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'httpClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$httpClientHash();

  @$internal
  @override
  $ProviderElement<http.Client> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  http.Client create(Ref ref) {
    return httpClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(http.Client value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<http.Client>(value),
    );
  }
}

String _$httpClientHash() => r'7f0620a393673068316af3b9d3fe7fff063ec774';

@ProviderFor(currencyRepository)
final currencyRepositoryProvider = CurrencyRepositoryProvider._();

final class CurrencyRepositoryProvider
    extends
        $FunctionalProvider<
          CurrencyRepository,
          CurrencyRepository,
          CurrencyRepository
        >
    with $Provider<CurrencyRepository> {
  CurrencyRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyRepositoryHash();

  @$internal
  @override
  $ProviderElement<CurrencyRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CurrencyRepository create(Ref ref) {
    return currencyRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CurrencyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CurrencyRepository>(value),
    );
  }
}

String _$currencyRepositoryHash() =>
    r'4a9c1a24a25f969fbeed8c36f39e5814614ffb96';

@ProviderFor(goldRepository)
final goldRepositoryProvider = GoldRepositoryProvider._();

final class GoldRepositoryProvider
    extends $FunctionalProvider<GoldRepository, GoldRepository, GoldRepository>
    with $Provider<GoldRepository> {
  GoldRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldRepositoryHash();

  @$internal
  @override
  $ProviderElement<GoldRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoldRepository create(Ref ref) {
    return goldRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoldRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoldRepository>(value),
    );
  }
}

String _$goldRepositoryHash() => r'f46a4f44827fd6d8b35f81af4b2ece0d9b7ca42f';

@ProviderFor(elazigOffset)
final elazigOffsetProvider = ElazigOffsetProvider._();

final class ElazigOffsetProvider
    extends $FunctionalProvider<double, double, double>
    with $Provider<double> {
  ElazigOffsetProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'elazigOffsetProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$elazigOffsetHash();

  @$internal
  @override
  $ProviderElement<double> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  double create(Ref ref) {
    return elazigOffset(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$elazigOffsetHash() => r'a8fbf65276102bcc067b1050e751f0a596205dd8';

@ProviderFor(yearlyInflationEstimate)
final yearlyInflationEstimateProvider = YearlyInflationEstimateProvider._();

final class YearlyInflationEstimateProvider
    extends $FunctionalProvider<double, double, double>
    with $Provider<double> {
  YearlyInflationEstimateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'yearlyInflationEstimateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$yearlyInflationEstimateHash();

  @$internal
  @override
  $ProviderElement<double> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  double create(Ref ref) {
    return yearlyInflationEstimate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$yearlyInflationEstimateHash() =>
    r'd1df64618cd375b1ddb50313fa58bd6a7b3c7829';

@ProviderFor(aiMarketAnalysisService)
final aiMarketAnalysisServiceProvider = AiMarketAnalysisServiceProvider._();

final class AiMarketAnalysisServiceProvider
    extends
        $FunctionalProvider<
          AiMarketAnalysisService,
          AiMarketAnalysisService,
          AiMarketAnalysisService
        >
    with $Provider<AiMarketAnalysisService> {
  AiMarketAnalysisServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiMarketAnalysisServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiMarketAnalysisServiceHash();

  @$internal
  @override
  $ProviderElement<AiMarketAnalysisService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AiMarketAnalysisService create(Ref ref) {
    return aiMarketAnalysisService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AiMarketAnalysisService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AiMarketAnalysisService>(value),
    );
  }
}

String _$aiMarketAnalysisServiceHash() =>
    r'd5e1fa77b87094f7aacb73ab5c033c5b292a17bd';

@ProviderFor(currencyPair)
final currencyPairProvider = CurrencyPairProvider._();

final class CurrencyPairProvider
    extends
        $FunctionalProvider<
          AsyncValue<CurrencyPair>,
          CurrencyPair,
          FutureOr<CurrencyPair>
        >
    with $FutureModifier<CurrencyPair>, $FutureProvider<CurrencyPair> {
  CurrencyPairProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyPairProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyPairHash();

  @$internal
  @override
  $FutureProviderElement<CurrencyPair> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CurrencyPair> create(Ref ref) {
    return currencyPair(ref);
  }
}

String _$currencyPairHash() => r'331572db3a633f99d95474f574f136ed48ed35cd';

@ProviderFor(goldPrices)
final goldPricesProvider = GoldPricesProvider._();

final class GoldPricesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<GoldPrice>>,
          List<GoldPrice>,
          FutureOr<List<GoldPrice>>
        >
    with $FutureModifier<List<GoldPrice>>, $FutureProvider<List<GoldPrice>> {
  GoldPricesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldPricesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldPricesHash();

  @$internal
  @override
  $FutureProviderElement<List<GoldPrice>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<GoldPrice>> create(Ref ref) {
    return goldPrices(ref);
  }
}

String _$goldPricesHash() => r'cab90f9ebc85916275d0d59b26c2809140055af2';

@ProviderFor(usdTryHistory)
final usdTryHistoryProvider = UsdTryHistoryProvider._();

final class UsdTryHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CurrencyHistoryPoint>>,
          List<CurrencyHistoryPoint>,
          FutureOr<List<CurrencyHistoryPoint>>
        >
    with
        $FutureModifier<List<CurrencyHistoryPoint>>,
        $FutureProvider<List<CurrencyHistoryPoint>> {
  UsdTryHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usdTryHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usdTryHistoryHash();

  @$internal
  @override
  $FutureProviderElement<List<CurrencyHistoryPoint>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CurrencyHistoryPoint>> create(Ref ref) {
    return usdTryHistory(ref);
  }
}

String _$usdTryHistoryHash() => r'd89bb6e91d6b9a6ea5952a4bc993cd720a14f949';

@ProviderFor(AiMarketSummary)
final aiMarketSummaryProvider = AiMarketSummaryProvider._();

final class AiMarketSummaryProvider
    extends $NotifierProvider<AiMarketSummary, AsyncValue<String?>> {
  AiMarketSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiMarketSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiMarketSummaryHash();

  @$internal
  @override
  AiMarketSummary create() => AiMarketSummary();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<String?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<String?>>(value),
    );
  }
}

String _$aiMarketSummaryHash() => r'1ec1a1dc56bfa0ceb4893df945d2cb1b48309954';

abstract class _$AiMarketSummary extends $Notifier<AsyncValue<String?>> {
  AsyncValue<String?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, AsyncValue<String?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, AsyncValue<String?>>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(LastUpdatedAt)
final lastUpdatedAtProvider = LastUpdatedAtProvider._();

final class LastUpdatedAtProvider
    extends $NotifierProvider<LastUpdatedAt, DateTime?> {
  LastUpdatedAtProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lastUpdatedAtProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lastUpdatedAtHash();

  @$internal
  @override
  LastUpdatedAt create() => LastUpdatedAt();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime?>(value),
    );
  }
}

String _$lastUpdatedAtHash() => r'03c16cc53cdb786fe44f6d65119c249dfc0b0f2a';

abstract class _$LastUpdatedAt extends $Notifier<DateTime?> {
  DateTime? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<DateTime?, DateTime?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime?, DateTime?>,
              DateTime?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
