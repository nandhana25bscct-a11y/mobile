import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/favourite_store.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _selectedLocation = 'All';
  String _selectedBudget = 'Any';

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
      location: 'Downtown',
    ),
    (
      title: 'UI/UX Design Basics',
      category: 'Design',
      icon: Icons.palette_outlined,
      level: 'Beginner',
      duration: '8 lessons',
      fees: '\$89',
      eligibility: 'Beginners',
      location: 'Online',
    ),
    (
      title: 'Business Strategy',
      category: 'Business',
      icon: Icons.business_center_outlined,
      level: 'Intermediate',
      duration: '10 lessons',
      fees: '\$129',
      eligibility: '2+ years experience',
      location: 'West Campus',
    ),
    (
      title: 'Data Analytics',
      category: 'Data',
      icon: Icons.bar_chart,
      level: 'Intermediate',
      duration: '14 lessons',
      fees: '\$139',
      eligibility: 'Basic statistics',
      location: 'City Center',
    ),
    (
      title: 'Python Programming',
      category: 'Development',
      icon: Icons.code,
      level: 'Beginner',
      duration: '16 lessons',
      fees: '\$99',
      eligibility: 'No experience needed',
      location: 'Online',
    ),
    (
      title: 'Digital Marketing',
      category: 'Marketing',
      icon: Icons.campaign_outlined,
      level: 'Beginner',
      duration: '9 lessons',
      fees: '\$79',
      eligibility: 'Beginners',
      location: 'Downtown',
    ),
    (
      title: 'Leadership Essentials',
      category: 'Personal Growth',
      icon: Icons.self_improvement,
      level: 'Advanced',
      duration: '7 lessons',
      fees: '\$119',
      eligibility: 'Working professionals',
      location: 'Online',
    ),
  ];

  final _trainingCentres = const [
    (
      name: 'SkillHub Academy',
      location: 'Downtown, 2.5 km',
      fees: '\$120 / course',
      rating: '4.8',
      reviews: '128 reviews',
      review: 'Great instructors and very practical lessons.',
      address: '24 Market Street, Downtown',
    ),
    (
      name: 'FutureTech Centre',
      location: 'West Campus, 4.1 km',
      fees: '\$95 / course',
      rating: '4.6',
      reviews: '96 reviews',
      review: 'Helpful staff and a modern learning environment.',
      address: '80 Innovation Avenue, West Campus',
    ),
    (
      name: 'Creative Learning Lab',
      location: 'City Center, 5.8 km',
      fees: '\$150 / course',
      rating: '4.9',
      reviews: '74 reviews',
      review: 'Excellent design courses with clear projects.',
      address: '15 Arts Lane, City Center',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFilters() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 8,
                bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Course Filters',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Category',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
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
                          'Marketing',
                          'Personal Growth',
                        ])
                          ChoiceChip(
                            key: category == 'All'
                                ? const Key('filterCategoryAll')
                                : null,
                            label: Text(category),
                            selected: _selectedCategory == category,
                            onSelected: (_) {
                              setSheetState(() => _selectedCategory = category);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Location',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final location in const [
                          'All',
                          'Downtown',
                          'West Campus',
                          'City Center',
                          'Online',
                        ])
                          ChoiceChip(
                            key: location == 'Online'
                                ? const Key('filterLocationOnline')
                                : null,
                            label: Text(location),
                            selected: _selectedLocation == location,
                            onSelected: (_) {
                              setSheetState(() => _selectedLocation = location);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Budget',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final budget in const [
                          'Any',
                          'Under \$100',
                          '\$100-\$130',
                          'Over \$130',
                        ])
                          ChoiceChip(
                            key: budget == 'Under \$100'
                                ? const Key('filterBudgetUnder100')
                                : null,
                            label: Text(budget),
                            selected: _selectedBudget == budget,
                            onSelected: (_) {
                              setSheetState(() => _selectedBudget = budget);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setSheetState(() {
                                _selectedCategory = 'All';
                                _selectedLocation = 'All';
                                _selectedBudget = 'Any';
                              });
                              setState(() {});
                            },
                            child: const Text('Reset'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            key: const Key('applyCourseFilters'),
                            onPressed: () {
                              setState(() {});
                              Navigator.of(sheetContext).pop();
                            },
                            child: const Text('Apply'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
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
      final matchesLocation =
          _selectedLocation == 'All' || course.location == _selectedLocation;
      final courseFee = int.parse(
        course.fees.replaceAll(RegExp(r'[^0-9]'), ''),
      );
      final matchesBudget =
          _selectedBudget == 'Any' ||
          (_selectedBudget == 'Under \$100' && courseFee < 100) ||
          (_selectedBudget == '\$100-\$130' &&
              courseFee >= 100 &&
              courseFee <= 130) ||
          (_selectedBudget == 'Over \$130' && courseFee > 130);
      return matchesSearch &&
          matchesCategory &&
          matchesLocation &&
          matchesBudget;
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
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              key: const Key('courseFilterButton'),
              onPressed: _openFilters,
              icon: const Icon(Icons.tune),
              label: const Text('Filters'),
            ),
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
          Row(
            children: [
              Expanded(
                child: Text(
                  'Available Skill Courses',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              TextButton.icon(
                key: const Key('compareCoursesButton'),
                onPressed: () {
                  Navigator.of(context).pushNamed('/compare-courses');
                },
                icon: const Icon(Icons.compare_arrows),
                label: const Text('Compare'),
              ),
            ],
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
                      Navigator.of(context).pushNamed(
                        '/course-details',
                        arguments: {
                          'title': course.title,
                          'category': course.category,
                          'icon': course.icon,
                          'fees': course.fees,
                          'duration': course.duration,
                          'eligibility': course.eligibility,
                        },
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
                    trailing: AnimatedBuilder(
                      animation: FavouriteStore.instance,
                      builder: (context, _) => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            key: Key('heart_${course.title}'),
                            tooltip:
                                FavouriteStore.instance.contains(course.title)
                                ? 'Remove ${course.title} from favourites'
                                : 'Save ${course.title} to favourites',
                            icon: Icon(
                              FavouriteStore.instance.contains(course.title)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Theme.of(context).colorScheme.primary,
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
                  Navigator.of(context).pushNamed('/training-centres');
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
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  key: Key(
                                    'explore_view_location_${centre.name}',
                                  ),
                                  onPressed: () async {
                                    final uri = Uri.https(
                                      'www.google.com',
                                      '/maps/search/',
                                      {'api': '1', 'query': centre.address},
                                    );
                                    await launchUrl(
                                      uri,
                                      mode: LaunchMode.externalApplication,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.map_outlined,
                                    size: 18,
                                  ),
                                  label: const Text('View Location'),
                                ),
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
