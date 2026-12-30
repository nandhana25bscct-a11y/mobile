import 'package:material_ui/material_ui.dart';

class CourseComparisonItem {
  const CourseComparisonItem({
    required this.title,
    required this.category,
    required this.fees,
    required this.duration,
    required this.timings,
  });

  final String title;
  final String category;
  final String fees;
  final String duration;
  final String timings;
}

class CourseComparisonScreen extends StatefulWidget {
  const CourseComparisonScreen({super.key});

  @override
  State<CourseComparisonScreen> createState() => _CourseComparisonScreenState();
}

class _CourseComparisonScreenState extends State<CourseComparisonScreen> {
  static const _courses = [
    CourseComparisonItem(
      title: 'Flutter App Development',
      category: 'Development',
      fees: '\$149',
      duration: '12 lessons',
      timings: 'Mon & Wed · 6 PM',
    ),
    CourseComparisonItem(
      title: 'UI/UX Design Basics',
      category: 'Design',
      fees: '\$89',
      duration: '8 lessons',
      timings: 'Tue & Thu · 5 PM',
    ),
    CourseComparisonItem(
      title: 'Data Analytics',
      category: 'Data',
      fees: '\$139',
      duration: '14 lessons',
      timings: 'Sat · 10 AM',
    ),
  ];

  final Set<String> _selectedTitles = {
    'Flutter App Development',
    'UI/UX Design Basics',
  };

  @override
  Widget build(BuildContext context) {
    final selected = _courses
        .where((course) => _selectedTitles.contains(course.title))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Compare Courses')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            Text(
              'Select courses',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            for (final course in _courses)
              Card(
                child: CheckboxListTile(
                  key: Key('compare_${course.title}'),
                  value: _selectedTitles.contains(course.title),
                  title: Text(course.title),
                  subtitle: Text(course.category),
                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        _selectedTitles.add(course.title);
                      } else {
                        _selectedTitles.remove(course.title);
                      }
                    });
                  },
                ),
              ),
            const SizedBox(height: 20),
            Text(
              'Comparison',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            if (selected.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text('Select at least one course')),
                ),
              )
            else
              Card(
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    key: const Key('courseComparisonTable'),
                    columnSpacing: 20,
                    columns: [
                      const DataColumn(label: Text('Details')),
                      for (final course in selected)
                        DataColumn(
                          label: SizedBox(
                            width: 150,
                            child: Text(
                              course.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                    ],
                    rows: [
                      _comparisonRow(
                        'Fees',
                        selected.map((course) => course.fees).toList(),
                        Icons.payments_outlined,
                      ),
                      _comparisonRow(
                        'Duration',
                        selected.map((course) => course.duration).toList(),
                        Icons.schedule_outlined,
                      ),
                      _comparisonRow(
                        'Timings',
                        selected.map((course) => course.timings).toList(),
                        Icons.calendar_month_outlined,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  DataRow _comparisonRow(String label, List<String> values, IconData icon) {
    return DataRow(
      cells: [
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        for (final value in values)
          DataCell(SizedBox(width: 150, child: Text(value))),
      ],
    );
  }
}
