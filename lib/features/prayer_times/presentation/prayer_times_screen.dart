import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  String _status = 'لم يتم تحديد الموقع';
  bool _loading = false;

  Future<void> _requestLocation() async {
    setState(() => _loading = true);
    final permission = await Permission.location.request();
    if (!permission.isGranted) {
      setState(() {
        _status = 'لم يُمنح إذن الموقع';
        _loading = false;
      });
      return;
    }
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _status = 'خدمة الموقع غير مفعلة';
        _loading = false;
      });
      return;
    }
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
      ),
    );
    setState(() {
      _status =
          'تم تحديد الموقع: ${position.latitude.toStringAsFixed(3)}, '
          '${position.longitude.toStringAsFixed(3)}';
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مواقيت الصلاة')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('الموقع'),
              subtitle: Text(_status),
              trailing: _loading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : FilledButton(
                      onPressed: _requestLocation,
                      child: const Text('تحديد'),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'يتم حساب المواقيت دون إرسال الموقع إلى خادم خارجي.'
                '\nسيتم ربط طريقة الحساب والمنبهات بالتاريخ والموقع في المرحلة التالية.',
                style: const TextStyle(height: 1.8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
