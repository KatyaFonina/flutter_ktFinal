import 'waffle_entity.dart';

abstract class WaffleRepository {
  Future<List<WaffleEntity>> getWaffles();
}