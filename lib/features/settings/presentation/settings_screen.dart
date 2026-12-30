import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('المظهر', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.system, label: Text('النظام')),
              ButtonSegment(value: ThemeMode.light, label: Text('فاتح')),
              ButtonSegment(value: ThemeMode.dark, label: Text('داكن')),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (values) {
              notifier.setThemeMode(values.first);
            },
          ),
          const SizedBox(height: 24),
          Text('حجم الخط', style: Theme.of(context).textTheme.titleMedium),
          Slider(
            value: settings.textScale,
            min: 0.85,
            max: 1.30,
            divisions: 9,
            label: '${(settings.textScale * 100).round()}%',
            onChanged: notifier.setTextScale,
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.language),
              title: Text('لغة التطبيق'),
              subtitle: Text('العربية'),
            ),
          ),
        ],
      ),
    );
  }
}
