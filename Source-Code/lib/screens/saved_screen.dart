import 'package:material_ui/material_ui.dart';

import '../services/favourite_store.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const courseDetails = <String, String>{
      'Flutter App Development': 'Development · 12 lessons',
      'UI/UX Design Basics': 'Design · 8 lessons',
      'Business Strategy': 'Business · 10 lessons',
      'Data Analytics': 'Data · 14 lessons',
      'Python Programming': 'Development · 16 lessons',
      'Digital Marketing': 'Marketing · 9 lessons',
      'Leadership Essentials': 'Personal Growth · 7 lessons',
      'Flutter Foundations': 'Development · 8 hours',
      'UI Design Basics': 'Design · 3 hours',
    };

    return SafeArea(
      child: AnimatedBuilder(
        animation: FavouriteStore.instance,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            children: [
              Text(
                'Saved',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 16),
              if (FavouriteStore.instance.titles.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(Icons.favorite_border, size: 48),
                        SizedBox(height: 12),
                        Text(
                          'No favourite courses yet',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                )
              else
                for (final title in FavouriteStore.instance.titles)
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.favorite)),
                      title: Text(title),
                      subtitle: Text(
                        courseDetails[title] ?? 'SkillFlow course',
                      ),
                      trailing: IconButton(
                        key: Key('remove_$title'),
                        tooltip: 'Remove $title',
                        icon: const Icon(Icons.favorite),
                        onPressed: () => FavouriteStore.instance.toggle(title),
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
