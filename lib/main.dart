// ✅ ВСЕ импорты — пути под твою структуру
import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'waffles/data/waffle_data.dart';              // ← интерфейс WaffleDataSource
import 'waffles/data/waffle_repository_impl.dart';
import 'waffles/domain/get_waffles.dart';            // ← класс GetWafflesUseCase
import 'waffles/presentation/waffle_list_page.dart';
import 'waffles/presentation/waffle_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔹 Сборка зависимостей (Composition Root)
    final dataSource = WaffleLocalDataSource();      // ✅ Исправлено: было WaffleData()
    final repository = WaffleRepositoryImpl(dataSource: dataSource);
    final getWaffles = GetWafflesUseCase(repository); // ✅ Исправлено: было GetWaffles()
    final viewModel = WaffleViewModel(getWaffles);

    return MaterialApp(
      title: 'Waffle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColor.bg),
      home: WaffleListPage(viewModel: viewModel),
    );
  }
}