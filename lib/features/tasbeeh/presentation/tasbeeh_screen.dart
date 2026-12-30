import 'package:material_ui/material_ui.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('التسبيح')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'سبحان الله',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 220,
                height: 220,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: scheme.primary,
                  ),
                  onPressed: () => setState(() => _count++),
                  child: Text(
                    '$_count',
                    style: Theme.of(context).textTheme.displaySmall
                        ?.copyWith(color: scheme.onPrimary),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: _count == 0
                        ? null
                        : () => setState(() => _count--),
                    icon: const Icon(Icons.undo),
                    label: const Text('تراجع'),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: () => setState(() => _count = 0),
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
