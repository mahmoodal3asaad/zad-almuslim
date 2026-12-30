import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('مواقيت الصلاة', Icons.mosque_outlined, '/prayer-times'),
      ('اتجاه القبلة', Icons.explore_outlined, '/qibla'),
      ('الإعدادات', Icons.settings_outlined, '/settings'),
      ('الخصوصية', Icons.shield_outlined, '/privacy'),
      ('عن التطبيق والمطور', Icons.info_outline, '/about'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('المزيد')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: Icon(item.$2),
            title: Text(item.$1),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => context.push(item.$3),
          );
        },
      ),
    );
  }
}
