import 'package:material_ui/material_ui.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الخصوصية')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'يعمل التطبيق دون الحاجة إلى حساب أو إرسال بيانات إلى خوادم تابعة للتطبيق.',
                style: TextStyle(height: 1.8),
              ),
            ),
          ),
          SizedBox(height: 12),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'تُحفظ المفضلة والتقدم والتفضيلات والتسبيح محليًا على الجهاز.'
                '\nلا يتم جمع الموقع الجغرافي أو مشاركته مع أي جهة خارجية.'
                '\nيطلب إذن الموقع فقط عند استخدام مواقيت الصلاة واتجاه القبلة.'
                '\nإشعارات الصلاة اختيارية ويمكن إيقافها من إعدادات الجهاز أو التطبيق.',
                style: TextStyle(height: 1.8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
