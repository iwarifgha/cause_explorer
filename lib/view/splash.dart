import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            const Spacer(),
            Container(
              width: 104,
              height: 104,
              decoration: const BoxDecoration(
                color: Color(0xFFE3F0E7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.volunteer_activism,
                color: forest,
                size: 52,
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Kindred',
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: forest,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Small acts of support create lasting change.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17, color: muted, height: 1.5),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton.icon(
                onPressed: () => context.goNamed('home'),
                icon: const Icon(Icons.arrow_forward),
                label: const Text(
                  'Get started',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: forest,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
