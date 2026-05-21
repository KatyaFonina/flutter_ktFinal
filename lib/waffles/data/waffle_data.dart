import 'waffle_model.dart';

abstract class WaffleDataSource {
  Future<List<WaffleModel>> getWaffles();
}

class WaffleLocalDataSource implements WaffleDataSource {
  @override
  Future<List<WaffleModel>> getWaffles() async {
    // Имитация задержки загрузки
    await Future.delayed(const Duration(seconds: 1));

    return [
      WaffleModel(
        imageUrl: 'img/waffle3.jpg',
        name: 'Венская вафля',
        about: 'Хрустящая вафля',
        withWhat: 'Отлично сочетается со сладким сиропом',
        price: 200.00,
      ),
      WaffleModel(
        imageUrl: 'img/waffle3.jpg',
        name: 'Бейгильская вафля',
        about: 'Хрустящая вафля',
        withWhat: 'Отлично сочетается со сладким сиропом',
        price: 200.00,
      ),
      WaffleModel(
        imageUrl: 'img/waffle3.jpg',
        name: 'Картофельная вафля',
        about: 'Хрустящая вафля из картофеля',
        withWhat: 'Отлично сочетается с сыром',
        price: 250.00,
      ),
      WaffleModel(
        imageUrl: 'img/waffle3.jpg',
        name: 'Сливовая вафля',
        about: 'Хрустящая вафля',
        withWhat: 'Отлично сочетается с йогуртом',
        price: 250.00,
      ),
    ];
  }
}