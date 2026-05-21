// ✅ Все импорты
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../domain/waffle_entity.dart';
import 'waffle_view_model.dart';

class WaffleListPage extends StatefulWidget {
  final WaffleViewModel viewModel;

  const WaffleListPage({super.key, required this.viewModel});

  @override
  State<WaffleListPage> createState() => _WaffleListPageState();
}

class _WaffleListPageState extends State<WaffleListPage> {
  @override
  void initState() {
    super.initState();
    // ViewModel уже загрузила данные в конструкторе
  }

  @override
  void dispose() {
    widget.viewModel.dispose(); // 🔹 Очищаем стримы
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hot Waffle'),
        foregroundColor: AppColor.colorText,
        backgroundColor: AppColor.bg2,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () {}),
          IconButton(icon: const Icon(Icons.person), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // 🔹 Подписка на загрузку
          StreamBuilder<bool>(
            stream: widget.viewModel.isLoadingStream,
            builder: (context, snapshot) {
              if (snapshot.data == true) {
                return const LinearProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(AppColor.accent),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 8),
          
          // 🔹 Подписка на ошибку
          StreamBuilder<String?>(
            stream: widget.viewModel.errorStream,
            builder: (context, snapshot) {
              if (snapshot.hasData && snapshot.data != null) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    snapshot.data!,
                    style: TextStyle(color: AppColor.accent, fontSize: 14),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          
          // 🔹 Подписка на данные
          Expanded(
            child: StreamBuilder<List<WaffleEntity>>(
              stream: widget.viewModel.wafflesStream,
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Список пуст'));
                }
                return _buildList(snapshot.data!);
              },
            ),
          ),
        ],
      ),
      bottomSheet: _buildSupportSection(),
    );
  }

  Widget _buildList(List<WaffleEntity> waffles) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: waffles.length,
      itemBuilder: (context, index) {
        final waffle = waffles[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    waffle.imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 150,
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(waffle.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColor.text)),
                const SizedBox(height: 6),
                Text(waffle.about, style: TextStyle(fontSize: 16, color: AppColor.text)),
                const SizedBox(height: 4),
                Text(waffle.withWhat, style: TextStyle(color: AppColor.text.withOpacity(0.7))),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${waffle.price.toStringAsFixed(2)} ₽', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColor.accent)),
                    ElevatedButton(onPressed: () {}, style: buttonStyle, child: const Text('В корзину')),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSupportSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppColor.bg2,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('💌 Есть вопросы?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColor.text)),
          const SizedBox(height: 8),
          Text('Напиши нам в чат — поможем с выбором!', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColor.text)),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {}, style: buttonStyle, child: const Text('Написать')),
        ],
      ),
    );
  }
}