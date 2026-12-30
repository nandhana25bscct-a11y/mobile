import 'package:material_ui/material_ui.dart';

class LearningScreen extends StatelessWidget {
  const LearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'My Learning',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: Icon(Icons.menu_book),
              title: Text('Flutter Foundations'),
              subtitle: Text('65% complete'),
              trailing: Text('8h'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.palette_outlined),
              title: Text('UI Design Basics'),
              subtitle: Text('30% complete'),
              trailing: Text('3h'),
            ),
          ),
        ],
      ),
    );
  }
}
