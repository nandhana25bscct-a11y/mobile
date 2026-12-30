import 'package:material_ui/material_ui.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final _savedItems = <Map<String, String>>[
    {'title': 'Flutter Foundations', 'subtitle': 'Development · 8 hours'},
    {'title': 'UI Design Basics', 'subtitle': 'Design · 3 hours'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Saved',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          if (_savedItems.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.bookmark_border, size: 48),
                    SizedBox(height: 12),
                    Text(
                      'No saved courses yet',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final item in List<Map<String, String>>.from(_savedItems))
              Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.menu_book)),
                  title: Text(item['title']!),
                  subtitle: Text(item['subtitle']!),
                  trailing: IconButton(
                    tooltip: 'Remove ${item['title']}',
                    icon: const Icon(Icons.bookmark),
                    onPressed: () {
                      setState(() => _savedItems.remove(item));
                    },
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
