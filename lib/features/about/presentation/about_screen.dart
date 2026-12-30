import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('عن التطبيق')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 44,
            child: Icon(Icons.menu_book, size: 42),
          ),
          const SizedBox(height: 16),
          Text(
            AppConstants.appName,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          const Text(
            'تطبيق إسلامي شامل للمستخدم المسلم',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          const Card(
            child: ListTile(
              leading: Icon(Icons.verified_outlined),
              title: Text('الإصدار'),
              subtitle: Text(AppConstants.appVersion),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('المطور'),
              subtitle: Text(AppConstants.developerName),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.favorite_outline),
              title: Text('رصيد المطور'),
              subtitle: Text(AppConstants.developerCredit),
            ),
          ),
          const SizedBox(height: 12),
          const Text(AppConstants.copyright, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
