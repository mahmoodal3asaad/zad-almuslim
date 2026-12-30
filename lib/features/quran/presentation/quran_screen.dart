import 'package:material_ui/material_ui.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('القرآن الكريم')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SearchBar(
            hintText: 'ابحث عن سورة',
            leading: const Icon(Icons.search),
            onChanged: (_) {},
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Text('1')),
              title: const Text('الفاتحة'),
              subtitle: const Text('مكية • 7 آيات'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Text('2')),
              title: const Text('البقرة'),
              subtitle: const Text('مدنية • 286 آية'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
