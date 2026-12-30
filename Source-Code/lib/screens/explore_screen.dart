import 'package:material_ui/material_ui.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';

  final _courses = const [
    (
      title: 'Flutter App Development',
      category: 'Development',
      icon: Icons.phone_android,
    ),
    (
      title: 'UI/UX Design Basics',
      category: 'Design',
      icon: Icons.palette_outlined,
    ),
    (
      title: 'Business Strategy',
      category: 'Business',
      icon: Icons.business_center_outlined,
    ),
    (title: 'Data Analytics', category: 'Data', icon: Icons.bar_chart),
    (title: 'Python Programming', category: 'Development', icon: Icons.code),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.toLowerCase().trim();
    final filteredCourses = _courses.where((course) {
      final matchesSearch =
          query.isEmpty ||
          course.title.toLowerCase().contains(query) ||
          course.category.toLowerCase().contains(query);
      final matchesCategory =
          _selectedCategory == 'All' || course.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Explore',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          SearchBar(
            key: const Key('courseSearchField'),
            controller: _searchController,
            hintText: 'Search courses',
            leading: const Icon(Icons.search),
            onChanged: (_) => setState(() {}),
            trailing: _searchController.text.isEmpty
                ? null
                : [
                    IconButton(
                      tooltip: 'Clear course search',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    ),
                  ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in const [
                'All',
                'Development',
                'Design',
                'Business',
                'Data',
              ])
                ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) {
                    setState(() => _selectedCategory = category);
                  },
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Courses',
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${course.title} selected')),
                      );
                    },
                    leading: CircleAvatar(child: Icon(course.icon)),
                    title: Text(
                      course.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(course.category),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
