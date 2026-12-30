# زاد المسلم - Zad Almuslim

تطبيق إسلامي Android مبني بـ Flutter وDart، ويعمل أساسه دون اتصال ويخزن التفضيلات والتقدم والتسبيح محليًا.

## المطور

- Mahmood Riyadh Al-Asaad
- محمود رياض الأسعد
- Developed with care by Mahmood Al-Asaad
- © Mahmood Al-Asaad. All rights reserved.

## الإصدارات والتقنيات

- إصدار التطبيق: `1.0.0+1`
- Flutter: نسخة مستقرة متوافقة
- Dart: sound null safety
- Material 3
- Riverpod
- GoRouter
- SQLite عبر `sqflite`
- SharedPreferences

## التشغيل

```powershell
flutter pub get
flutter run
```

## البناء لـ Android

```powershell
flutter build apk --release
flutter build appbundle --release
```

مخرجات البناء المتوقعة:

- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

اسم الحزمة:

```text
com.mahmoodalasad.zadalmuslim
```

## البنية

المشروع feature-first، مع فصل واضح لطبقات التطبيق والتوجيه والثيم والخدمات والميزات:

```text
lib/
  app/
  core/
  features/
  router/
  theme/
test/
```

## الخصوصية

- لا يتطلب التطبيق حسابًا أو خدمة سحابية إلزامية.
- لا يُرسل الموقع إلى خادم خارجي.
- يطلب إذن الموقع فقط عند تفعيل ميزة الموقع أو القبلة.
- الإشعارات والتفضيلات والبيانات المحفوظة تبقى على الجهاز.

## التحقق

```powershell
dart format lib test
flutter pub get
flutter analyze
flutter test
```

## حالة التنفيذ

- أساس المشروع والتنقل بين خمسة أقسام رئيسية جاهز.
- الشاشات الرئيسية للقرآن والأذكار والتسبيح متوفرة كطبقة أولى قابلة للتوسعة.
- الإعدادات والثيم العربي RTL والخصوصية وصفحة المطور جاهزة.
- مواقيت الصلاة والقبلة والإشعارات تتطلب إكمال مزودي الحسابات والمستشعرات في المراحل التالية.
