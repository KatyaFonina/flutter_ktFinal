// ✅ Все импорты — путь к GetWafflesUseCase
import 'package:rxdart/rxdart.dart';
import '../domain/get_waffles.dart';        // ← импортируем файл
import '../domain/waffle_entity.dart';

class WaffleViewModel {
  final GetWafflesUseCase _getWaffles;      // ✅ Исправлено: тип GetWafflesUseCase

  // 🔹 Публичные стримы для UI
  final wafflesStream = BehaviorSubject<List<WaffleEntity>>();
  final isLoadingStream = BehaviorSubject<bool>();
  final errorStream = BehaviorSubject<String?>();

  WaffleViewModel(this._getWaffles) {
    _init();
  }

  Future<void> _init() async {
    await _loadWaffles();
  }

  Future<void> _loadWaffles() async {
    isLoadingStream.add(true);
    errorStream.add(null);
    
    try {
      final data = await _getWaffles();  // вызов через call()
      wafflesStream.add(data);
    } catch (e) {
      errorStream.add('Ошибка загрузки: $e');
    } finally {
      isLoadingStream.add(false);
    }
  }

  void dispose() {
    wafflesStream.close();
    isLoadingStream.close();
    errorStream.close();
  }
}