import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/domain/use_case/statistic/get_daily_statistics.dart';
import 'package:mizan/domain/use_case/statistic/monthly_statistics_use_case.dart';
import 'package:mizan/presentation/assistant/ux/comparison.dart';

/// ComparisonFetcher — Asynchronously fetches historical statistics for comparison chips
/// with a bounded 60-second in-memory cache and non-blocking failure tolerance.
@lazySingleton
class ComparisonFetcher {
  static const int _maxCacheEntries = 40;
  static final DateFormat _apiDateFormat = DateFormat('yyyy-MM-dd');

  final DailyStatisticsUseCase _dailyUseCase;
  final MonthlyStatisticsUseCase _monthlyUseCase;
  final Map<String, (DateTime, double)> _cache =
      <String, (DateTime, double)>{};

  ComparisonFetcher(this._dailyUseCase, this._monthlyUseCase);

  void _putCache(String key, DateTime now, double value) {
    if (_cache.length >= _maxCacheEntries && !_cache.containsKey(key)) {
      _cache.remove(_cache.keys.first);
    }
    _cache[key] = (now, value);
  }

  Future<double?> fetchPreviousValue({
    required ComparisonSource source,
    required bool isPurchases,
  }) async {
    final String cacheKey =
        '${source.date?.toIso8601String()}_${source.year}_${source.month}_$isPurchases';
    final DateTime now = DateTime.now();

    // Check 60-second cache
    final (DateTime, double)? cached = _cache[cacheKey];
    if (cached != null && now.difference(cached.$1).inSeconds < 60) {
      return cached.$2;
    }

    try {
      if (source.date != null) {
        final String dateStr = _apiDateFormat.format(source.date!);
        final res = await _dailyUseCase.execute(dateStr);
        return res.fold(
          (_) => null,
          (StatisticsPageModel stats) {
            final double val = isPurchases
                ? stats.totalPurchases.toDouble()
                : stats.totalSales.toDouble();
            _putCache(cacheKey, now, val);
            return val;
          },
        );
      } else if (source.year != null && source.month != null) {
        final res = await _monthlyUseCase.execute(
          MonthlyStatisticsInput(
            year: source.year.toString(),
            month: source.month.toString(),
          ),
        );
        return res.fold(
          (_) => null,
          (StatisticsPageModel stats) {
            final double val = isPurchases
                ? stats.totalPurchases.toDouble()
                : stats.totalSales.toDouble();
            _putCache(cacheKey, now, val);
            return val;
          },
        );
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  void clearCache() => _cache.clear();
}
