import 'waffle_entity.dart';
import 'waffle_repository.dart';

class GetWafflesUseCase {
  final WaffleRepository repository;
  GetWafflesUseCase(this.repository);

  Future<List<WaffleEntity>> call() async {
    return await repository.getWaffles();
  }
}