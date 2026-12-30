import 'package:material_ui/material_ui.dart';

class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({
    super.key,
    required this.title,
    required this.category,
    required this.icon,
    required this.fees,
    required this.duration,
    required this.eligibility,
  });

  final String title;
  final String category;
  final IconData icon;
  final String fees;
  final String duration;
  final String eligibility;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Course Details')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, colors.tertiary],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(child: Icon(icon, size: 72, color: Colors.white)),
            ),
            const SizedBox(height: 20),
            Text(
              category,
              style: TextStyle(
                color: colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  _DetailTile(
                    icon: Icons.payments_outlined,
                    label: 'Fees',
                    value: fees,
                  ),
                  const Divider(height: 1),
                  _DetailTile(
                    icon: Icons.schedule_outlined,
                    label: 'Duration',
                    value: duration,
                  ),
                  const Divider(height: 1),
                  _DetailTile(
                    icon: Icons.verified_outlined,
                    label: 'Eligibility',
                    value: eligibility,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                key: const Key('enrollButton'),
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    '/enroll',
                    arguments: {
                      'title': title,
                      'fees': fees,
                    },
                  );
                },
                child: const Text(
                  'Enroll Now',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}
