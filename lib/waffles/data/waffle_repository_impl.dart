import '../domain/waffle_entity.dart';
import '../domain/waffle_repository.dart';
import 'waffle_data.dart';

class WaffleRepositoryImpl implements WaffleRepository {
  final WaffleDataSource dataSource;

  WaffleRepositoryImpl({required this.dataSource});

  @override
  Future<List<WaffleEntity>> getWaffles() async {
    final models = await dataSource.getWaffles();
    return models.map((model) => model.toEntity()).toList();
  }
}