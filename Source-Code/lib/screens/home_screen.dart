import 'package:material_ui/material_ui.dart';

import '../widgets/skill_flow_logo.dart';
import '../services/favourite_store.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  final _courses = const [
    (
      title: 'Flutter App Development',
      category: 'Development',
      lessons: '12 lessons',
      icon: Icons.phone_android,
    ),
    (
      title: 'UI/UX Design Basics',
      category: 'Design',
      lessons: '8 lessons',
      icon: Icons.palette_outlined,
    ),
    (
      title: 'Data Analytics',
      category: 'Data',
      lessons: '10 lessons',
      icon: Icons.bar_chart,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final query = _searchController.text.toLowerCase();
    final filteredCourses = _courses
        .where(
          (course) =>
              course.title.toLowerCase().contains(query) ||
              course.category.toLowerCase().contains(query),
        )
        .toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            children: [
              const SkillFlowLogo(size: 52),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Good morning',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Keep building your skills',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          SearchBar(
            key: const Key('homeSearchField'),
            controller: _searchController,
            hintText: 'Search courses',
            leading: const Icon(Icons.search),
            onChanged: (_) => setState(() {}),
            trailing: _searchController.text.isEmpty
                ? null
                : [
                    IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    ),
                  ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.tertiary],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CONTINUE LEARNING',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Flutter Foundations',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 12),
                LinearProgressIndicator(
                  value: 0.65,
                  color: Colors.white,
                  backgroundColor: Colors.white24,
                  minHeight: 6,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Featured Courses',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          if (filteredCourses.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('No courses found')),
              ),
            )
          else
            for (final course in filteredCourses)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: ListTile(
                    onTap: () {
                      final fees = switch (course.title) {
                        'Flutter App Development' => '\$149',
                        'UI/UX Design Basics' => '\$89',
                        _ => '\$139',
                      };
                      Navigator.of(context).pushNamed(
                        '/course-details',
                        arguments: {
                          'title': course.title,
                          'category': course.category,
                          'icon': course.icon,
                          'fees': fees,
                          'duration': course.lessons,
                          'eligibility': 'Open to learners',
                        },
                      );
                    },
                    leading: CircleAvatar(child: Icon(course.icon)),
                    title: Text(
                      course.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text('${course.category} · ${course.lessons}'),
                    trailing: AnimatedBuilder(
                      animation: FavouriteStore.instance,
                      builder: (context, _) => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            key: Key('home_heart_${course.title}'),
                            tooltip: 'Favourite ${course.title}',
                            icon: Icon(
                              FavouriteStore.instance.contains(course.title)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                            ),
                            onPressed: () =>
                                FavouriteStore.instance.toggle(course.title),
                          ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          const SizedBox(height: 12),
          Text(
            'Today',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('State management lesson opened'),
                  ),
                );
              },
              leading: const CircleAvatar(child: Icon(Icons.play_arrow)),
              title: const Text('State management'),
              subtitle: const Text('Lesson 4 of 6'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
        ],
      ),
    );
  }
}
