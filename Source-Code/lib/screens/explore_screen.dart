import 'package:material_ui/material_ui.dart';

import 'course_details_screen.dart';
import 'training_centres_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';

  final _categories = const [
    (title: 'Development', icon: Icons.code),
    (title: 'Design', icon: Icons.palette_outlined),
    (title: 'Business', icon: Icons.business_center_outlined),
    (title: 'Data', icon: Icons.bar_chart),
    (title: 'Marketing', icon: Icons.campaign_outlined),
    (title: 'Personal Growth', icon: Icons.self_improvement),
  ];

  final _courses = const [
    (
      title: 'Flutter App Development',
      category: 'Development',
      icon: Icons.phone_android,
      level: 'Beginner',
      duration: '12 lessons',
      fees: '\$149',
      eligibility: 'Beginners',
    ),
    (
      title: 'UI/UX Design Basics',
      category: 'Design',
      icon: Icons.palette_outlined,
      level: 'Beginner',
      duration: '8 lessons',
      fees: '\$89',
      eligibility: 'Beginners',
    ),
    (
      title: 'Business Strategy',
      category: 'Business',
      icon: Icons.business_center_outlined,
      level: 'Intermediate',
      duration: '10 lessons',
      fees: '\$129',
      eligibility: '2+ years experience',
    ),
    (
      title: 'Data Analytics',
      category: 'Data',
      icon: Icons.bar_chart,
      level: 'Intermediate',
      duration: '14 lessons',
      fees: '\$139',
      eligibility: 'Basic statistics',
    ),
    (
      title: 'Python Programming',
      category: 'Development',
      icon: Icons.code,
      level: 'Beginner',
      duration: '16 lessons',
      fees: '\$99',
      eligibility: 'No experience needed',
    ),
    (
      title: 'Digital Marketing',
      category: 'Marketing',
      icon: Icons.campaign_outlined,
      level: 'Beginner',
      duration: '9 lessons',
      fees: '\$79',
      eligibility: 'Beginners',
    ),
    (
      title: 'Leadership Essentials',
      category: 'Personal Growth',
      icon: Icons.self_improvement,
      level: 'Advanced',
      duration: '7 lessons',
      fees: '\$119',
      eligibility: 'Working professionals',
    ),
  ];

  final _trainingCentres = const [
    (
      name: 'SkillHub Academy',
      location: 'Downtown, 2.5 km',
      fees: '\$120 / course',
      rating: '4.8',
    ),
    (
      name: 'FutureTech Centre',
      location: 'West Campus, 4.1 km',
      fees: '\$95 / course',
      rating: '4.6',
    ),
    (
      name: 'Creative Learning Lab',
      location: 'City Center, 5.8 km',
      fees: '\$150 / course',
      rating: '4.9',
    ),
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
          Text(
            'Skill Categories',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            key: const Key('skillCategoryGrid'),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.35,
            ),
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory == category.title;

              return Card(
                color: isSelected
                    ? Theme.of(context).colorScheme.primaryContainer
                    : null,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    setState(
                      () => _selectedCategory = isSelected
                          ? 'All'
                          : category.title,
                    );
                  },
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category.icon,
                          size: 34,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          category.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Text(
            'Available Skill Courses',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            '${filteredCourses.length} courses available',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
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
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CourseDetailsScreen(
                            title: course.title,
                            category: course.category,
                            icon: course.icon,
                            fees: course.fees,
                            duration: course.duration,
                            eligibility: course.eligibility,
                          ),
                        ),
                      );
                    },
                    leading: CircleAvatar(child: Icon(course.icon)),
                    title: Text(
                      course.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${course.category} · ${course.level} · ${course.duration}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                ),
              ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Training Centres',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              TextButton(
                key: const Key('viewTrainingCentresButton'),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const TrainingCentresScreen(),
                    ),
                  );
                },
                child: const Text('View all'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final centre in _trainingCentres)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${centre.name} selected')),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .primaryContainer,
                          child: Icon(
                            Icons.school_outlined,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                centre.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    size: 17,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      centre.location,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  const Icon(Icons.payments_outlined, size: 17),
                                  const SizedBox(width: 4),
                                  Text(centre.fees),
                                  const Spacer(),
                                  const Icon(
                                    Icons.star,
                                    size: 18,
                                    color: Color(0xFFFFB300),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    centre.rating,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
