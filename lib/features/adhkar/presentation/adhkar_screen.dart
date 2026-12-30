import 'package:material_ui/material_ui.dart';

class AdhkarScreen extends StatelessWidget {
  const AdhkarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const categories = [
      ('أذكار الصباح', Icons.wb_sunny_outlined),
      ('أذكار المساء', Icons.nights_stay_outlined),
      ('أذكار بعد الصلاة', Icons.mosque_outlined),
      ('أذكار النوم والاستيقاظ', Icons.bedtime_outlined),
      ('أدعية يومية', Icons.favorite_outline),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('الأذكار')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          return Card(
            child: ListTile(
              leading: Icon(category.$2),
              title: Text(category.$1),
              trailing: const Icon(Icons.chevron_left),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
