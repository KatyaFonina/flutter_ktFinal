import '../domain/waffle_entity.dart';

class WaffleModel extends WaffleEntity {
  WaffleModel({
    required super.imageUrl,
    required super.name,
    required super.about,
    required super.withWhat,
    required super.price,
  });

  WaffleEntity toEntity() => WaffleEntity(
        imageUrl: imageUrl,
        name: name,
        about: about,
        withWhat: withWhat,
        price: price,
      );

  factory WaffleModel.fromMap(Map<String, dynamic> map) => WaffleModel(
        imageUrl: map['imageUrl'] as String,
        name: map['name'] as String,
        about: map['about'] as String,
        withWhat: map['withWhat'] as String,
        price: map['price'] as double,
      );
}